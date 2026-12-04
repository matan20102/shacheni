import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../../data/auth.dart';
import '../../data/building/supabase_building_repository.dart';
import '../../l10n/l10n.dart';
import 'glass_widgets.dart';
import '../../app/brand.dart';

/// One deliberate acceptance of all pending versions. Reading a document never
/// marks it accepted; only the user's checkbox and Continue invoke onAccept.
class BuildingConsentScreen extends StatefulWidget {
  const BuildingConsentScreen({
    super.key,
    required this.documents,
    required this.onAccept,
    required this.onSignOut,
  });
  final List<LegalDoc> documents;
  final Future<void> Function(List<String>) onAccept;
  final Future<void> Function() onSignOut;
  @override
  State<BuildingConsentScreen> createState() => _BuildingConsentScreenState();
}

class _BuildingConsentScreenState extends State<BuildingConsentScreen> {
  bool accepted = false, busy = false;
  String? error;
  @override
  void didUpdateWidget(BuildingConsentScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final previous = oldWidget.documents
        .map((d) => '${d.type}:${d.version}')
        .join('|');
    final current = widget.documents
        .map((d) => '${d.type}:${d.version}')
        .join('|');
    if (previous != current) accepted = false;
  }

  @override
  Widget build(BuildContext context) => GlassBackground(
    child: Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Eyebrow(appNameEnglish),
                      const SizedBox(width: Space.l),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: SoftTag(
                            context.l10n.consentAlmostHome,
                            icon: Icons.home_outlined,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.xl),
                  const Center(child: BuildingMark(size: 72)),
                  const SizedBox(height: Space.l),
                  Text(
                    context.l10n.consentTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: Space.m),
                  Text(
                    context.l10n.consentIntro,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.7,
                      color: context.glass.muted,
                    ),
                  ),
                  const SizedBox(height: Space.xl),
                  GlassPanel(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    child: Column(
                      children: [
                        for (var i = 0; i < widget.documents.length; i++) ...[
                          if (i > 0) const Divider(height: 1),
                          _DocumentLink(
                            document: widget.documents[i],
                            onTap: () => _read(widget.documents[i]),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: Space.l),
                  GlassPanel(
                    padding: const EdgeInsets.all(8),
                    radius: 22,
                    child: CheckboxListTile(
                      key: const Key('legal-consent-checkbox'),
                      value: accepted,
                      onChanged: busy
                          ? null
                          : (value) =>
                                setState(() => accepted = value ?? false),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                      title: Text(
                        _acceptanceLabel(),
                        style: const TextStyle(fontSize: 13, height: 1.7),
                      ),
                      activeColor: context.glass.accent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                  const SizedBox(height: Space.xl),
                  if (error != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Semantics(
                        liveRegion: true,
                        child: Text(
                          error!,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: context.glass.error),
                        ),
                      ),
                    ),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    key: const Key('legal-consent-continue'),
                    onPressed: !accepted || busy || widget.documents.isEmpty
                        ? null
                        : _continue,
                    icon: busy
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: context.glass.onAccent,
                            ),
                          )
                        : const Icon(Icons.arrow_forward_rounded, size: 20),
                    label: Text(
                      busy
                          ? context.l10n.consentSaving
                          : context.l10n.consentContinue,
                    ),
                  ),
                  const SizedBox(height: Space.m),
                  TextButton(
                    onPressed: busy ? null : widget.onSignOut,
                    child: Text(
                      context.l10n.accountSignOut,
                      style: TextStyle(
                        color: context.glass.muted,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  String _acceptanceLabel() {
    final l10n = context.l10n;
    final names = widget.documents.map((d) => _documentTitle(l10n, d)).toList();
    final labels = names.length < 2
        ? names.join()
        : l10n.consentListAnd(
            names.take(names.length - 1).join(', '),
            names.last,
          );
    return l10n.consentAccept(labels);
  }

  Future<void> _continue() async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.onAccept(widget.documents.map((d) => d.type).toList());
    } catch (failure) {
      if (mounted) setState(() => error = buildingErrorMessage(failure));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _read(LegalDoc document) => showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: false,
    constraints: const BoxConstraints(maxWidth: 640),
    builder: (ctx) => SizedBox(
      height: MediaQuery.sizeOf(ctx).height * .85,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 18, 14, 14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _documentTitle(ctx.l10n, document),
                        style: Theme.of(ctx).textTheme.titleLarge,
                      ),
                      Text(
                        ctx.l10n.consentVersion(document.version),
                        style: TextStyle(
                          fontSize: 11,
                          color: context.glass.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: ctx.l10n.consentCloseDocument,
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: SelectableText(
                document.body,
                style: const TextStyle(fontSize: 15, height: 1.85),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(ctx.l10n.consentBackToApp(ctx.l10n.appName)),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

String _documentTitle(AppLocalizations l10n, LegalDoc document) =>
    switch (document.type) {
      'terms' => l10n.consentTermsTitle,
      'privacy' => l10n.consentPrivacyTitle,
      _ => document.title,
    };

class _DocumentLink extends StatelessWidget {
  const _DocumentLink({required this.document, required this.onTap});
  final LegalDoc document;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(18),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: context.glass.accent.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              document.type == 'privacy'
                  ? Icons.shield_outlined
                  : Icons.description_outlined,
              color: context.glass.accent,
              size: 24,
            ),
          ),
          const SizedBox(width: Space.l),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _documentTitle(context.l10n, document),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: Space.xs),
                Text(
                  document.type == 'privacy'
                      ? context.l10n.consentPrivacySubtitle
                      : context.l10n.consentTermsSubtitle(context.l10n.appName),
                  style: TextStyle(fontSize: 12, color: context.glass.muted),
                ),
              ],
            ),
          ),
          const SizedBox(width: Space.s),
          Icon(
            Icons.chevron_left_rounded,
            color: context.glass.muted,
            size: 22,
          ),
        ],
      ),
    ),
  );
}

@Preview(name: '$appNameHebrew · קבלת פנים ואישור', size: Size(390, 844))
Widget buildingConsentPreview() => MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: buildingTheme(),
  home: Directionality(
    textDirection: TextDirection.rtl,
    child: BuildingConsentScreen(
      documents: const [
        LegalDoc(
          type: 'terms',
          version: 'preview',
          title: 'תנאי השימוש',
          body: 'תצוגה מקדימה של המסמך בלבד.',
        ),
        LegalDoc(
          type: 'privacy',
          version: 'preview',
          title: 'מדיניות הפרטיות',
          body: 'תצוגה מקדימה של המסמך בלבד.',
        ),
      ],
      onAccept: consentPreviewAccept,
      onSignOut: consentPreviewSignOut,
    ),
  ),
);
Future<void> consentPreviewAccept(List<String> types) async {}
Future<void> consentPreviewSignOut() async {}
