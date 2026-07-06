import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/location/location_service.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/widgets/app_button.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';
import 'package:lanely/features/waybills/presentation/waybills_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

Future<bool?> showReportParcelSheet(
  BuildContext context, {
  required String waybillId,
  required String parcelId,
  required String parcelLabel,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: _ReportParcelSheet(
        waybillId: waybillId,
        parcelId: parcelId,
        parcelLabel: parcelLabel,
      ),
    ),
  );
}

class _ReportParcelSheet extends ConsumerStatefulWidget {
  const _ReportParcelSheet({
    required this.waybillId,
    required this.parcelId,
    required this.parcelLabel,
  });

  final String waybillId;
  final String parcelId;
  final String parcelLabel;

  @override
  ConsumerState<_ReportParcelSheet> createState() => _ReportParcelSheetState();
}

class _ReportParcelSheetState extends ConsumerState<_ReportParcelSheet> {
  final _noteController = TextEditingController();
  String? _selectedPreset;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _noteController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  List<({String preset, String label})> _presets(AppLocalizations l10n) => [
    (preset: 'refused', label: l10n.reportReasonRefused),
    (preset: 'damaged', label: l10n.reportReasonDamaged),
    (preset: 'recipientAbsent', label: l10n.reportReasonRecipientAbsent),
    (preset: 'other', label: l10n.reportReasonOther),
  ];

  void _applyPreset(String preset, String label) {
    setState(() {
      _selectedPreset = preset;
      if (preset == 'other') {
        _noteController.clear();
      } else {
        _noteController.text = label;
      }
    });
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final note = _noteController.text.trim();
    setState(() => _submitting = true);
    Coordinate? coordinate;
    try {
      coordinate = await ref.read(locationServiceProvider).currentPosition();
    } catch (_) {
      coordinate = null;
    }
    try {
      await ref
          .read(waybillsApiProvider)
          .changeParcelStatus(
            widget.waybillId,
            widget.parcelId,
            status: ParcelStatus.failed,
            note: note.isEmpty ? null : note,
            latitude: coordinate?.latitude,
            longitude: coordinate?.longitude,
          );
      if (!mounted) return;
      ref.invalidate(waybillDetailProvider(widget.waybillId));
      Navigator.of(context).pop(true);
    } on ApiError catch (error) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(describeError(l10n, error))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final canSubmit = _noteController.text.trim().isNotEmpty && !_submitting;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.reportParcelTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            widget.parcelLabel,
            style: theme.textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              for (final item in _presets(l10n))
                ChoiceChip(
                  label: Text(item.label),
                  selected: _selectedPreset == item.preset,
                  onSelected: _submitting
                      ? null
                      : (_) => _applyPreset(item.preset, item.label),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _noteController,
            enabled: !_submitting,
            maxLength: 2000,
            maxLines: 3,
            decoration: InputDecoration(labelText: l10n.reportNoteLabel),
          ),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.reportParcelSubmit,
            icon: Icons.report_gmailerrorred_outlined,
            variant: AppButtonVariant.destructive,
            isLoading: _submitting,
            onPressed: canSubmit ? _submit : null,
          ),
        ],
      ),
    );
  }
}
