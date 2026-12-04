import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../../data/building/address_catalog.dart';
import '../../l10n/l10n.dart';
import 'glass_widgets.dart';

@Preview(name: 'נייבור · בחירת כתובת', size: Size(390, 844))
Widget addressPickerPreview() => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: buildingTheme(),
  home: Scaffold(
    body: Directionality(
      textDirection: TextDirection.rtl,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: AddressPicker(onChanged: (_) {}),
      ),
    ),
  ),
);

/// Reference streets help with spelling; a new/unlisted address can be entered.
class AddressPicker extends StatefulWidget {
  const AddressPicker({super.key, required this.onChanged, this.catalog});
  final ValueChanged<String> onChanged;
  final AddressCatalog? catalog;
  @override
  State<AddressPicker> createState() => _AddressPickerState();
}

class _AddressPickerState extends State<AddressPicker> {
  final input = TextEditingController(), number = TextEditingController();
  final focus = FocusNode(), numberFocus = FocusNode();
  AddressChoice? selected;
  @override
  void initState() {
    super.initState();
    input.addListener(_inputChanged);
    number.addListener(_emit);
  }

  void _inputChanged() {
    if (selected != null && input.text != selected!.label) {
      setState(() => selected = null);
      number.clear();
    }
    _emit();
  }

  String get value {
    if (input.text.trim().isEmpty) return '';
    if (selected != null) {
      return '${selected!.street} ${number.text.trim()}, ${selected!.city}';
    }
    final parts = input.text.trim().split(',');
    return parts.length == 2
        ? '${parts.first.trim()} ${number.text.trim()}, ${parts.last.trim()}'
        : '${input.text.trim()} ${number.text.trim()}'.trim();
  }

  void _emit() => widget.onChanged(value);

  FutureOr<Iterable<AddressChoice>> _options(TextEditingValue value) {
    if (value.text.trim().length < 2) return const [];
    final catalog = widget.catalog ?? AddressCatalog.cached;
    if (catalog != null) return catalog.search(value.text);
    return AddressCatalog.load()
        .then<Iterable<AddressChoice>>((index) => index.search(value.text))
        .catchError((Object _) => const <AddressChoice>[]);
  }

  @override
  void dispose() {
    input.dispose();
    number.dispose();
    focus.dispose();
    numberFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      RawAutocomplete<AddressChoice>(
        textEditingController: input,
        focusNode: focus,
        displayStringForOption: (option) => option.label,
        optionsBuilder: _options,
        onSelected: (option) {
          setState(() => selected = option);
          _emit();
          numberFocus.requestFocus();
        },
        fieldViewBuilder: (context, controller, fieldFocus, submit) =>
            TextFormField(
              key: const Key('building-address'),
              controller: controller,
              focusNode: fieldFocus,
              maxLength: 100,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: context.l10n.addressStreetCity,
                hintText: context.l10n.addressStreetCity,
                counterText: '',
              ),
              validator: (_) => value.isEmpty
                  ? context.l10n.addressRequired
                  : value.length > 100
                  ? context.l10n.addressTooLong
                  : null,
            ),
        optionsViewBuilder: (context, onSelected, options) => Align(
          alignment: Alignment.topRight,
          child: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(18),
            clipBehavior: Clip.antiAlias,
            color: context.glass.sheet,
            child: SizedBox(
              width: (MediaQuery.sizeOf(context).width - 48).clamp(200, 592),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 200),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (context, i) {
                    final option = options.elementAt(i);
                    return ListTile(
                      dense: true,
                      visualDensity: VisualDensity.compact,
                      leading: Icon(
                        Icons.location_on_outlined,
                        color: context.glass.accent,
                        size: 20,
                      ),
                      title: Text(option.street),
                      subtitle: Text(option.city),
                      onTap: () => onSelected(option),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: Space.m),
      TextFormField(
        key: const Key('building-house-number'),
        controller: number,
        focusNode: numberFocus,
        maxLength: 40,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(
          labelText: context.l10n.addressNumberLabel,
          hintText: context.l10n.addressNumberHint,
          helperText: context.l10n.addressNumberHelper,
          counterText: '',
        ),
        validator: (text) => text == null || text.trim().isEmpty
            ? context.l10n.addressNumberRequired
            : null,
      ),
      const SizedBox(height: Space.s),
      Text(
        selected == null
            ? context.l10n.addressPickHint
            : context.l10n.addressSource,
        style: TextStyle(fontSize: 11, color: context.glass.muted),
      ),
    ],
  );
}
