import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lanely/app/router.dart';
import 'package:lanely/core/location/location_service.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/widgets/app_button.dart';
import 'package:lanely/core/widgets/app_card.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/domain/value_objects.dart';
import 'package:lanely/features/waybills/presentation/waybills_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

enum _LocationState { capturing, captured, unavailable }

class ReportAnomalyScreen extends ConsumerStatefulWidget {
  const ReportAnomalyScreen({super.key, required this.waybillId});

  final String waybillId;

  @override
  ConsumerState<ReportAnomalyScreen> createState() =>
      _ReportAnomalyScreenState();
}

class _ReportAnomalyScreenState extends ConsumerState<ReportAnomalyScreen> {
  final _reasonController = TextEditingController();
  final _noteController = TextEditingController();
  String? _selectedPreset;
  XFile? _photo;
  Coordinate? _coordinate;
  _LocationState _locationState = _LocationState.capturing;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _reasonController.addListener(() => setState(() {}));
    _captureLocation();
  }

  @override
  void dispose() {
    _reasonController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _captureLocation() async {
    setState(() => _locationState = _LocationState.capturing);
    try {
      final coordinate = await ref
          .read(locationServiceProvider)
          .currentPosition();
      if (!mounted) return;
      setState(() {
        _coordinate = coordinate;
        _locationState = coordinate != null
            ? _LocationState.captured
            : _LocationState.unavailable;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _locationState = _LocationState.unavailable);
    }
  }

  List<({String preset, String label})> _presets(AppLocalizations l10n) => [
    (preset: 'recipientAbsent', label: l10n.reportReasonRecipientAbsent),
    (preset: 'wrongAddress', label: l10n.reportReasonWrongAddress),
    (preset: 'refused', label: l10n.reportReasonRefused),
    (preset: 'damaged', label: l10n.reportReasonDamaged),
    (preset: 'noAccess', label: l10n.reportReasonNoAccess),
    (preset: 'other', label: l10n.reportReasonOther),
  ];

  void _applyPreset(String preset, String label) {
    setState(() {
      _selectedPreset = preset;
      if (preset == 'other') {
        _reasonController.clear();
      } else {
        _reasonController.text = label;
      }
    });
  }

  Future<void> _pickPhoto() async {
    final l10n = AppLocalizations.of(context)!;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.proofTakePhoto),
              onTap: () => Navigator.of(context).pop(ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.proofFromGallery),
              onTap: () => Navigator.of(context).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;
    final picked = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1920,
      imageQuality: 85,
    );
    if (picked != null && mounted) setState(() => _photo = picked);
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    final reason = _reasonController.text.trim();
    final note = _noteController.text.trim();
    setState(() => _submitting = true);
    final api = ref.read(waybillsApiProvider);
    try {
      final photo = _photo;
      if (photo != null) {
        await api.uploadProof(
          widget.waybillId,
          filePath: photo.path,
          filename: photo.name,
        );
      }
      await api.changeStatus(
        widget.waybillId,
        status: WaybillStatus.failed,
        failureReason: reason,
        note: note.isEmpty ? null : note,
        latitude: _coordinate?.latitude,
        longitude: _coordinate?.longitude,
      );

      if (!mounted) return;
      ref.invalidate(waybillDetailProvider(widget.waybillId));
      ref.invalidate(dayOrdersProvider);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.reportSuccess)));
      context.go(AppRoutes.waybills);
    } on ApiError catch (error) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(describeError(l10n, error))));
      if (error.isForbidden) {
        ref.invalidate(dayOrdersProvider);
        context.go(AppRoutes.waybills);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final canSubmit = _reasonController.text.trim().isNotEmpty && !_submitting;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportTitle)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  Text(
                    l10n.reportWaybillIntro,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.n700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    l10n.reportQuickReasons,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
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
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _reasonController,
                    enabled: !_submitting,
                    maxLength: 1000,
                    maxLines: 2,
                    decoration: InputDecoration(
                      labelText: l10n.reportReasonLabel,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _noteController,
                    enabled: !_submitting,
                    maxLength: 2000,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: l10n.reportNoteLabel,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _LocationCard(
                    state: _locationState,
                    coordinate: _coordinate,
                    onRetry: _submitting ? null : _captureLocation,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _PhotoField(
                    photo: _photo,
                    onPick: _submitting ? null : _pickPhoto,
                    onRemove: _submitting
                        ? null
                        : () => setState(() => _photo = null),
                  ),
                ],
              ),
            ),
            _BottomBar(
              child: AppButton(
                label: l10n.reportSubmit,
                icon: Icons.report_gmailerrorred_outlined,
                variant: AppButtonVariant.destructive,
                isLoading: _submitting,
                onPressed: canSubmit ? _submit : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  const _LocationCard({
    required this.state,
    required this.coordinate,
    required this.onRetry,
  });

  final _LocationState state;
  final Coordinate? coordinate;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    final (IconData icon, Color color, String text) = switch (state) {
      _LocationState.capturing => (
        Icons.my_location,
        AppColors.info,
        l10n.reportLocationCapturing,
      ),
      _LocationState.captured => (
        Icons.location_on,
        AppColors.success,
        '${l10n.reportLocationCaptured}'
            '${coordinate != null ? ' (${coordinate!.latitude.toStringAsFixed(5)}, ${coordinate!.longitude.toStringAsFixed(5)})' : ''}',
      ),
      _LocationState.unavailable => (
        Icons.location_off,
        AppColors.warning,
        l10n.reportLocationUnavailable,
      ),
    };

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text, style: theme.textTheme.bodySmall)),
          if (state == _LocationState.capturing)
            const SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else if (state == _LocationState.unavailable && onRetry != null)
            TextButton(
              onPressed: onRetry,
              child: Text(l10n.reportLocationRetry),
            ),
        ],
      ),
    );
  }
}

class _PhotoField extends StatelessWidget {
  const _PhotoField({
    required this.photo,
    required this.onPick,
    required this.onRemove,
  });

  final XFile? photo;
  final VoidCallback? onPick;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (photo != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Image.file(
                File(photo!.path),
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image_outlined),
              ),
            ),
          ),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onPick,
                icon: const Icon(Icons.add_a_photo_outlined),
                label: Text(
                  photo == null ? l10n.reportAddPhoto : l10n.reportChangePhoto,
                ),
              ),
            ),
            if (photo != null) ...[
              const SizedBox(width: AppSpacing.md),
              IconButton(
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline),
                tooltip: l10n.reportRemovePhoto,
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: child,
        ),
      ),
    );
  }
}
