import 'package:flutter/material.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/l10n/app_localizations.dart';
import 'package:signature/signature.dart';

class SignaturePad extends StatelessWidget {
  const SignaturePad({super.key, required this.controller});

  final SignatureController controller;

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
            height: 200,
            backgroundColor: AppColors.white,
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: controller.clear,
            icon: const Icon(Icons.undo),
            label: Text(l10n.signatureClear),
          ),
        ),
      ],
    );
  }
}
