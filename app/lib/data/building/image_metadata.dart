import 'dart:typed_data';

/// Removes embedded metadata from a photo before it leaves the device.
///
/// Phone photos carry EXIF, XMP and IPTC blocks that can hold the GPS position
/// where the photo was taken, the camera and the time. Neighbours only need
/// the picture. JPEG keeps a minimal EXIF block with the orientation alone, so
/// a photo that relies on it is not shown sideways.
///
/// Returns null for a type it does not handle or a file that does not parse
/// cleanly: such a photo is not attached, because its metadata could not be
/// removed.
Uint8List? stripImageMetadata(Uint8List bytes, String mimeType) {
  try {
    return switch (mimeType) {
      'image/jpeg' => _stripJpeg(bytes),
      'image/png' => _stripPng(bytes),
      'image/webp' => _stripWebp(bytes),
      _ => null,
    };
  } on RangeError {
    return null;
  }
}

int _u16be(Uint8List b, int i) => b[i] << 8 | b[i + 1];
int _u32be(Uint8List b, int i) =>
    b[i] << 24 | b[i + 1] << 16 | b[i + 2] << 8 | b[i + 3];
int _u32le(Uint8List b, int i) =>
    b[i] | b[i + 1] << 8 | b[i + 2] << 16 | b[i + 3] << 24;

bool _startsWith(Uint8List b, int at, List<int> prefix) {
  if (at + prefix.length > b.length) return false;
  for (var i = 0; i < prefix.length; i++) {
    if (b[at + i] != prefix[i]) return false;
  }
  return true;
}

const _exifHeader = [0x45, 0x78, 0x69, 0x66, 0x00, 0x00]; // "Exif\0\0"

Uint8List? _stripJpeg(Uint8List b) {
  if (b.length < 4 || b[0] != 0xFF || b[1] != 0xD8) return null;
  final kept = <Uint8List>[];
  var orientation = 1;
  var app0End = -1;
  var i = 2;
  while (true) {
    if (i + 2 > b.length || b[i] != 0xFF) return null;
    final marker = b[i + 1];
    if (marker == 0xFF) {
      i++; // Fill byte.
      continue;
    }
    if (marker == 0xD9) {
      kept.add(Uint8List.sublistView(b, i, i + 2));
      break;
    }
    if (marker == 0xDA) {
      // Start of scan: image data up to the end-of-image marker. Inside the
      // data a 0xFF byte is always followed by 0x00 or a restart marker, so the
      // first FF D9 ends the image. Whatever a phone appends after it (a second
      // picture with its own EXIF, motion-photo data) is dropped.
      if (i + 4 > b.length) return null;
      final header = i + 2 + _u16be(b, i + 2);
      final eoi = header > b.length ? null : _endOfImage(b, header);
      if (eoi == null) return null;
      kept.add(Uint8List.sublistView(b, i, eoi));
      break;
    }
    if (marker == 0x01 || (marker >= 0xD0 && marker <= 0xD7)) {
      kept.add(Uint8List.sublistView(b, i, i + 2));
      i += 2;
      continue;
    }
    if (i + 4 > b.length) return null;
    final end = i + 2 + _u16be(b, i + 2);
    if (end > b.length || end < i + 4) return null;
    if (marker == 0xE1) {
      // EXIF or XMP. Only the orientation survives.
      if (_startsWith(b, i + 4, _exifHeader)) {
        orientation = _exifOrientation(b, i + 4 + _exifHeader.length, end);
      }
    } else if (marker != 0xED &&
        marker != 0xFE &&
        !(marker == 0xE2 && _startsWith(b, i + 4, _mpfHeader))) {
      // APP13 (IPTC), comments and the APP2 index of appended pictures (MPF)
      // are dropped; everything else, such as the colour profile, is kept.
      kept.add(Uint8List.sublistView(b, i, end));
      if (marker == 0xE0 && app0End < 0) app0End = kept.length;
    }
    i = end;
  }
  if (orientation != 1) {
    kept.insert(app0End < 0 ? 0 : app0End, _orientationExif(orientation));
  }
  final out = BytesBuilder(copy: false)..add(const [0xFF, 0xD8]);
  kept.forEach(out.add);
  return out.takeBytes();
}

const _mpfHeader = [0x4D, 0x50, 0x46, 0x00]; // "MPF\0"

/// The index just past the first end-of-image marker at or after [from].
int? _endOfImage(Uint8List b, int from) {
  for (var k = from; k + 1 < b.length; k++) {
    if (b[k] == 0xFF && b[k + 1] == 0xD9) return k + 2;
  }
  return null;
}

/// The orientation tag of IFD0, or 1 when it is absent or unreadable.
int _exifOrientation(Uint8List b, int tiff, int end) {
  if (tiff + 8 > end) return 1;
  final little = b[tiff] == 0x49 && b[tiff + 1] == 0x49;
  final big = b[tiff] == 0x4D && b[tiff + 1] == 0x4D;
  if (!little && !big) return 1;
  int u16(int at) => little ? b[at] | b[at + 1] << 8 : _u16be(b, at);
  int u32(int at) => little ? _u32le(b, at) : _u32be(b, at);
  final ifd = tiff + u32(tiff + 4);
  if (ifd + 2 > end) return 1;
  final count = u16(ifd);
  for (var k = 0; k < count; k++) {
    final entry = ifd + 2 + 12 * k;
    if (entry + 12 > end) return 1;
    if (u16(entry) == 0x0112) {
      final value = u16(entry + 8);
      return value >= 1 && value <= 8 ? value : 1;
    }
  }
  return 1;
}

/// A big-endian EXIF segment holding only the orientation tag.
Uint8List _orientationExif(int orientation) => Uint8List.fromList([
  0xFF, 0xE1, 0x00, 0x22, // APP1, length 34
  ..._exifHeader,
  0x4D, 0x4D, 0x00, 0x2A, 0x00, 0x00, 0x00, 0x08, // TIFF header, IFD0 at 8
  0x00, 0x01, // one entry
  0x01, 0x12, 0x00, 0x03, 0x00, 0x00, 0x00, 0x01, // orientation, SHORT, 1
  0x00, orientation, 0x00, 0x00,
  0x00, 0x00, 0x00, 0x00, // no next IFD
]);

const _pngSignature = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A];
const _pngMetadata = {'eXIf', 'tEXt', 'zTXt', 'iTXt'};

Uint8List? _stripPng(Uint8List b) {
  if (!_startsWith(b, 0, _pngSignature)) return null;
  final out = BytesBuilder(copy: false)..add(Uint8List.sublistView(b, 0, 8));
  var i = 8;
  while (i < b.length) {
    if (i + 12 > b.length) return null;
    final end = i + 12 + _u32be(b, i);
    if (end > b.length) return null;
    final type = String.fromCharCodes(b, i + 4, i + 8);
    if (!_pngMetadata.contains(type)) out.add(Uint8List.sublistView(b, i, end));
    i = end;
    if (type == 'IEND') break;
  }
  return out.takeBytes();
}

Uint8List? _stripWebp(Uint8List b) {
  if (b.length < 12 ||
      String.fromCharCodes(b, 0, 4) != 'RIFF' ||
      String.fromCharCodes(b, 8, 12) != 'WEBP') {
    return null;
  }
  final chunks = <Uint8List>[];
  var i = 12;
  while (i + 8 <= b.length) {
    final size = _u32le(b, i + 4);
    final end = i + 8 + size + (size & 1);
    if (end > b.length) return null;
    final type = String.fromCharCodes(b, i, i + 4);
    if (type != 'EXIF' && type != 'XMP ') {
      final chunk = Uint8List.fromList(Uint8List.sublistView(b, i, end));
      // VP8X flags: clear "has EXIF" and "has XMP".
      if (type == 'VP8X' && chunk.length > 8) chunk[8] &= ~0x0C;
      chunks.add(chunk);
    }
    i = end;
  }
  final body = chunks.fold<int>(4, (n, c) => n + c.length);
  final out = BytesBuilder(copy: false)
    ..add('RIFF'.codeUnits)
    ..add([body & 0xFF, body >> 8 & 0xFF, body >> 16 & 0xFF, body >> 24 & 0xFF])
    ..add('WEBP'.codeUnits);
  chunks.forEach(out.add);
  return out.takeBytes();
}
