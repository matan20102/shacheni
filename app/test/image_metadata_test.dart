import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shacheni_app/data/building/image_metadata.dart';

List<int> _segment(int marker, List<int> payload) => [
  0xFF,
  marker,
  (payload.length + 2) >> 8,
  (payload.length + 2) & 0xFF,
  ...payload,
];

/// A little-endian EXIF block with an orientation tag and a GPS pointer.
List<int> _exif({required int orientation}) => [
  ...'Exif'.codeUnits, 0, 0,
  0x49, 0x49, 0x2A, 0x00, 0x08, 0x00, 0x00, 0x00, // II, IFD0 at 8
  0x02, 0x00, // two entries
  0x12, 0x01, 0x03, 0x00, 0x01, 0x00, 0x00, 0x00, orientation, 0x00, 0, 0,
  0x25, 0x88, 0x04, 0x00, 0x01, 0x00, 0x00, 0x00, 0x26, 0x00, 0, 0, // GPS IFD
  0, 0, 0, 0,
  ...'GPS 31.7683N 35.2137E'.codeUnits,
];

final _app0 = _segment(0xE0, [...'JFIF'.codeUnits, 0, 1, 1, 0, 0, 1, 0, 1, 0, 0]);
final _dqt = _segment(0xDB, List.filled(65, 7));
final _scan = [0xFF, 0xDA, 0x00, 0x08, 1, 2, 3, 4, 5, 6, 0x11, 0x22, 0xFF, 0xD9];

Uint8List _jpeg(List<List<int>> segments) =>
    Uint8List.fromList([0xFF, 0xD8, for (final s in segments) ...s, ..._scan]);

bool _contains(Uint8List haystack, String needle) =>
    String.fromCharCodes(haystack).contains(needle);

int? _orientationOf(Uint8List jpeg) {
  final text = String.fromCharCodes(jpeg);
  final at = text.indexOf('Exif');
  if (at < 0) return null;
  // The rewritten block is big-endian with the value right after the entry header.
  return jpeg[at + 6 + 8 + 2 + 8 + 1];
}

void main() {
  test('JPEG loses EXIF, XMP, IPTC and comments but keeps the image', () {
    final input = _jpeg([
      _app0,
      _segment(0xE1, _exif(orientation: 1)),
      _segment(0xE1, [...'http://ns.adobe.com/xap/1.0/'.codeUnits, 0, ...'<x:xmpmeta/>'.codeUnits]),
      _segment(0xED, [...'Photoshop 3.0'.codeUnits, 0, 1, 2]),
      _segment(0xFE, 'taken at home'.codeUnits),
      _dqt,
    ]);
    final out = stripImageMetadata(input, 'image/jpeg')!;
    expect(_contains(out, 'GPS'), isFalse);
    expect(_contains(out, 'Exif'), isFalse);
    expect(_contains(out, 'xmpmeta'), isFalse);
    expect(_contains(out, 'Photoshop'), isFalse);
    expect(_contains(out, 'taken at home'), isFalse);
    expect(out, Uint8List.fromList([0xFF, 0xD8, ..._app0, ..._dqt, ..._scan]));
  });

  test('JPEG keeps a rotated orientation and nothing else of EXIF', () {
    final input = _jpeg([_app0, _segment(0xE1, _exif(orientation: 6)), _dqt]);
    final out = stripImageMetadata(input, 'image/jpeg')!;
    expect(_contains(out, 'GPS'), isFalse);
    expect(_orientationOf(out), 6);
    // Placed after JFIF, before the quantisation tables.
    final text = String.fromCharCodes(out);
    expect(text.indexOf('JFIF') < text.indexOf('Exif'), isTrue);
    expect(out.sublist(out.length - _scan.length), _scan);
  });

  test('big-endian EXIF orientation is read too', () {
    final exif = [
      ...'Exif'.codeUnits, 0, 0,
      0x4D, 0x4D, 0x00, 0x2A, 0x00, 0x00, 0x00, 0x08,
      0x00, 0x01,
      0x01, 0x12, 0x00, 0x03, 0x00, 0x00, 0x00, 0x01, 0x00, 0x08, 0, 0,
      0, 0, 0, 0,
    ];
    final out = stripImageMetadata(_jpeg([_segment(0xE1, exif), _dqt]), 'image/jpeg')!;
    expect(_orientationOf(out), 8);
  });

  test('a truncated JPEG is refused rather than sent with its metadata', () {
    final input = Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE1, 0x10, 0x00, 1, 2]);
    expect(stripImageMetadata(input, 'image/jpeg'), isNull);
    // Image data that never reaches its end-of-image marker is refused too.
    final open = Uint8List.fromList([
      0xFF, 0xD8, ..._app0, 0xFF, 0xDA, 0x00, 0x08, 1, 2, 3, 4, 5, 6, 0x11, //
    ]);
    expect(stripImageMetadata(open, 'image/jpeg'), isNull);
  });

  test('a picture appended after the image, and its MPF index, are dropped', () {
    final second = [
      0xFF, 0xD8, ..._segment(0xE1, _exif(orientation: 1)), ..._scan, //
    ];
    final mpf = _segment(0xE2, [...'MPF'.codeUnits, 0, 1, 2, 3]);
    final icc = _segment(0xE2, [...'ICC_PROFILE'.codeUnits, 0, 1, 1]);
    final input = Uint8List.fromList([
      ..._jpeg([_app0, icc, mpf, _dqt]),
      ...second,
    ]);
    final out = stripImageMetadata(input, 'image/jpeg')!;
    expect(_contains(out, 'GPS'), isFalse);
    expect(_contains(out, 'MPF'), isFalse);
    expect(_contains(out, 'ICC_PROFILE'), isTrue, reason: 'colours stay');
    expect(
      out,
      Uint8List.fromList([0xFF, 0xD8, ..._app0, ...icc, ..._dqt, ..._scan]),
    );
  });

  test('PNG loses text and EXIF chunks', () {
    List<int> chunk(String type, List<int> data) => [
      0, 0, data.length >> 8, data.length & 0xFF,
      ...type.codeUnits, ...data, 9, 9, 9, 9,
    ];
    final ihdr = chunk('IHDR', List.filled(13, 1));
    final idat = chunk('IDAT', [5, 6, 7]);
    final iend = chunk('IEND', []);
    final input = Uint8List.fromList([
      0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A,
      ...ihdr,
      ...chunk('tEXt', [...'Location'.codeUnits, 0, ...'home'.codeUnits]),
      ...chunk('eXIf', 'GPS'.codeUnits),
      ...idat,
      ...iend,
    ]);
    final out = stripImageMetadata(input, 'image/png')!;
    expect(_contains(out, 'Location'), isFalse);
    expect(_contains(out, 'GPS'), isFalse);
    expect(out, Uint8List.fromList([...input.sublist(0, 8), ...ihdr, ...idat, ...iend]));
  });

  test('WebP loses EXIF and XMP, and the header stays consistent', () {
    List<int> chunk(String type, List<int> data) => [
      ...type.codeUnits, data.length, 0, 0, 0, ...data, if (data.length.isOdd) 0,
    ];
    final vp8x = chunk('VP8X', [0x0C | 0x10, 0, 0, 0, 1, 0, 0, 1, 0, 0]);
    final image = chunk('VP8 ', [1, 2, 3, 4, 5]);
    final body = [
      ...'WEBP'.codeUnits, ...vp8x, ...image,
      ...chunk('EXIF', 'GPS'.codeUnits), ...chunk('XMP ', '<x/>'.codeUnits),
    ];
    final input = Uint8List.fromList([...'RIFF'.codeUnits, body.length, 0, 0, 0, ...body]);
    final out = stripImageMetadata(input, 'image/webp')!;
    expect(_contains(out, 'GPS'), isFalse);
    expect(_contains(out, '<x/>'), isFalse);
    final size = ByteData.sublistView(out).getUint32(4, Endian.little);
    expect(size, out.length - 8);
    expect(out[20] & 0x0C, 0, reason: 'EXIF and XMP flags are cleared');
    expect(out[20] & 0x10, 0x10, reason: 'other flags stay');
  });

  test('other types and garbage are refused', () {
    final gif = Uint8List.fromList('GIF89a'.codeUnits);
    expect(stripImageMetadata(gif, 'image/gif'), isNull);
    final junk = Uint8List.fromList([1, 2, 3]);
    expect(stripImageMetadata(junk, 'image/jpeg'), isNull);
    expect(stripImageMetadata(junk, 'image/png'), isNull);
    expect(stripImageMetadata(junk, 'image/webp'), isNull);
  });
}
