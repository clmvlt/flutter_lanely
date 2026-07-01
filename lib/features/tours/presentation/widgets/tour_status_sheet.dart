import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/features/tours/presentation/tours_providers.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/presentation/status_labels.dart';
import 'package:lanely/l10n/app_localizations.dart';

Future<bool?> showTourStatusSheet(
  BuildContext context, {
  required String tourId,
  required TourStatus current,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: _TourStatusSheet(tourId: tourId, current: current),
    ),
  );
}

class _TourStatusSheet extends ConsumerStatefulWidget {
  const _TourStatusSheet({required this.tourId, required this.current});

  final String tourId;
  final TourStatus current;

  @override
  ConsumerState<_TourStatusSheet> createState() => _TourStatusSheetState();
}

class _TourStatusSheetState extends ConsumerState<_TourStatusSheet> {
  late TourStatus _selected = widget.current;
  final _noteController = TextEditingController();
  bool _submitting = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _submitting = true);
    try {
      await ref.read(toursApiProvider).changeStatus(
            widget.tourId,
            status: _selected,
            note: _noteController.text.trim().isEmpty
                ? null
                : _noteController.text.trim(),
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on ApiError catch (error) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(describeError(l10n, error))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
          Text(
            l10n.tourChangeStatus,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final status in TourStatus.values)
                ChoiceChip(
                  label: Text(tourStatusLabel(l10n, status)),
                  selected: _selected == status,
                  onSelected: _submitting
                      ? null
                      : (_) => setState(() => _selected = status),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _noteController,
            enabled: !_submitting,
            maxLines: 2,
            decoration: InputDecoration(labelText: l10n.statusNote),
          ),
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(
            onPressed: _submitting ? null : _submit,
            child: _submitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.commonApply),
          ),
        ],
      ),
    );
  }
}
