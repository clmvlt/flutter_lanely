import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/l10n/app_localizations.dart';
import 'package:signature/signature.dart';

class SignaturePad extends StatelessWidget {
  const SignaturePad({super.key, required this.controller});

  final SignatureController controller;

  Future<void> _openFullscreen(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _FullscreenSignature(controller: controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.n200),
            borderRadius: BorderRadius.circular(AppRadius.md),
            color: AppColors.white,
          ),
          clipBehavior: Clip.antiAlias,
          child: Signature(
            controller: controller,
            height: 300,
            backgroundColor: AppColors.white,
          ),
        ),
        Row(
          children: [
            TextButton.icon(
              onPressed: () => _openFullscreen(context),
              icon: const Icon(Icons.fullscreen),
              label: Text(l10n.signatureFullscreen),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: controller.clear,
              icon: const Icon(Icons.undo),
              label: Text(l10n.signatureClear),
            ),
          ],
        ),
      ],
    );
  }
}

class _FullscreenSignature extends StatefulWidget {
  const _FullscreenSignature({required this.controller});

  final SignatureController controller;

  @override
  State<_FullscreenSignature> createState() => _FullscreenSignatureState();
}

class _FullscreenSignatureState extends State<_FullscreenSignature> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: Text(l10n.signatureSignerName),
        actions: [
          TextButton.icon(
            onPressed: widget.controller.clear,
            icon: const Icon(Icons.undo),
            label: Text(l10n.signatureClear),
          ),
          TextButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.check),
            label: Text(l10n.signatureDone),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: SizedBox.expand(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.n200),
                borderRadius: BorderRadius.circular(AppRadius.md),
                color: AppColors.white,
              ),
              clipBehavior: Clip.antiAlias,
              child: Signature(
                controller: widget.controller,
                width: double.infinity,
                height: double.infinity,
                backgroundColor: AppColors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
