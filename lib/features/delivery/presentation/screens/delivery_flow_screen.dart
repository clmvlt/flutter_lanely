import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/core/utils/formatting.dart';
import 'package:lanely/core/widgets/app_error_view.dart';
import 'package:lanely/features/delivery/domain/delivery_phase.dart';
import 'package:lanely/features/delivery/presentation/widgets/signature_pad.dart';
import 'package:lanely/features/transport/domain/enums.dart';
import 'package:lanely/features/transport/presentation/status_labels.dart';
import 'package:lanely/features/waybills/domain/waybill.dart';
import 'package:lanely/features/waybills/presentation/waybills_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';
import 'package:signature/signature.dart';

class DeliveryFlowScreen extends ConsumerStatefulWidget {
  const DeliveryFlowScreen({
    super.key,
    required this.waybillId,
    required this.phase,
  });

  final String waybillId;
  final DeliveryPhase phase;

  @override
  ConsumerState<DeliveryFlowScreen> createState() => _DeliveryFlowScreenState();
}

class _DeliveryFlowScreenState extends ConsumerState<DeliveryFlowScreen> {
  static const int _stepCount = 4;

  int _step = 0;
  final Set<String> _failedParcelIds = {};
  XFile? _photo;
  final _signerNameController = TextEditingController();
  final _placeController = TextEditingController();
  late final SignatureController _signatureController;
  late final DateTime _signedAtPreview;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _signedAtPreview = DateTime.now().toUtc();
    _signatureController = SignatureController(
      penStrokeWidth: 3,
      penColor: AppColors.n900,
      exportBackgroundColor: AppColors.white,
    );
    _signatureController.addListener(_onSignatureChanged);
    _signerNameController.addListener(_onSignatureChanged);
  }

  void _onSignatureChanged() {
    if (_step == 2 && mounted) setState(() {});
  }

  @override
  void dispose() {
    _signatureController.removeListener(_onSignatureChanged);
    _signatureController.dispose();
    _signerNameController.dispose();
    _placeController.dispose();
    super.dispose();
  }

  bool get _canProceed {
    if (_step == 2) {
      return _signatureController.isNotEmpty &&
          _signerNameController.text.trim().isNotEmpty;
    }
    return true;
  }

  void _goBack() {
    if (_step > 0) setState(() => _step -= 1);
  }

  void _goNext() {
    if (_step < _stepCount - 1) setState(() => _step += 1);
  }

  Future<void> _pickPhoto(ImageSource source) async {
    final picked = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1920,
      imageQuality: 85,
    );
    if (picked != null && mounted) {
      setState(() => _photo = picked);
    }
  }

  Future<void> _choosePhotoSource() async {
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
    if (source != null) await _pickPhoto(source);
  }

  Future<void> _submit(Waybill waybill) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _submitting = true);
    final api = ref.read(waybillsApiProvider);
    try {
      for (final parcel in waybill.goodsLines) {
        final target = _failedParcelIds.contains(parcel.id)
            ? ParcelStatus.failed
            : widget.phase.targetParcelStatus;
        if (parcel.status != target) {
          await api.changeParcelStatus(waybill.id, parcel.id, status: target);
        }
      }

      final photo = _photo;
      if (photo != null) {
        await api.uploadProof(
          waybill.id,
          filePath: photo.path,
          filename: photo.name,
        );
      }

      await api.addSignature(
        waybill.id,
        role: widget.phase.signatureRole,
        signerName: _signerNameController.text.trim(),
        place: _placeController.text.trim().isEmpty
            ? null
            : _placeController.text.trim(),
        method: SignatureMethod.drawn,
      );

      await api.changeStatus(
        waybill.id,
        status: widget.phase.targetWaybillStatus,
      );

      if (!mounted) return;
      ref.invalidate(waybillDetailProvider(waybill.id));
      ref.invalidate(dayOrdersProvider);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.deliveryProcessDone)));
      context.pop();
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
    final waybillAsync = ref.watch(waybillDetailProvider(widget.waybillId));
    final title = widget.phase == DeliveryPhase.loading
        ? l10n.deliveryLoadingTitle
        : l10n.deliveryDeliveryTitle;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: waybillAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => AppErrorView(
            message: describeError(l10n, error),
            onRetry: () =>
                ref.invalidate(waybillDetailProvider(widget.waybillId)),
          ),
          data: (waybill) => _buildFlow(context, l10n, waybill),
        ),
      ),
    );
  }

  Widget _buildFlow(
    BuildContext context,
    AppLocalizations l10n,
    Waybill waybill,
  ) {
    return Column(
      children: [
        _StepIndicator(current: _step),
        Expanded(
          child: AbsorbPointer(
            absorbing: _submitting,
            child: _buildStep(context, l10n, waybill),
          ),
        ),
        _BottomBar(
          step: _step,
          lastStep: _stepCount - 1,
          submitting: _submitting,
          canProceed: _canProceed,
          onBack: _goBack,
          onNext: _goNext,
          onValidate: () => _submit(waybill),
        ),
      ],
    );
  }

  Widget _buildStep(
    BuildContext context,
    AppLocalizations l10n,
    Waybill waybill,
  ) {
    switch (_step) {
      case 0:
        return _ParcelsStep(
          phase: widget.phase,
          parcels: waybill.goodsLines,
          failedParcelIds: _failedParcelIds,
          onToggleFailed: (id, failed) => setState(() {
            failed ? _failedParcelIds.add(id) : _failedParcelIds.remove(id);
          }),
        );
      case 1:
        return _PhotoStep(
          photo: _photo,
          onPick: _choosePhotoSource,
          onRemove: () => setState(() => _photo = null),
        );
      case 2:
        return _SignatureStep(
          phase: widget.phase,
          signedAt: _signedAtPreview,
          signerNameController: _signerNameController,
          placeController: _placeController,
          signatureController: _signatureController,
        );
      default:
        return _ReviewStep(
          phase: widget.phase,
          parcels: waybill.goodsLines,
          failedParcelIds: _failedParcelIds,
          hasPhoto: _photo != null,
          signerName: _signerNameController.text.trim(),
        );
    }
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final labels = [
      l10n.deliveryStepParcels,
      l10n.deliveryStepPhoto,
      l10n.deliveryStepSignature,
      l10n.deliveryStepReview,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            _StepDot(index: i, current: current, label: labels[i]),
            if (i < labels.length - 1)
              Expanded(
                child: Container(
                  height: 2,
                  margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                  color: i < current
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outlineVariant,
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({
    required this.index,
    required this.current,
    required this.label,
  });

  final int index;
  final int current;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final done = index < current;
    final active = index == current;
    final color = (done || active)
        ? theme.colorScheme.primary
        : theme.colorScheme.outlineVariant;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? color : Colors.transparent,
            border: Border.all(color: color, width: 2),
          ),
          child: done
              ? Icon(Icons.check, size: 16, color: theme.colorScheme.onPrimary)
              : Text(
                  '${index + 1}',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: active ? theme.colorScheme.onPrimary : color,
                    fontWeight: FontWeight.w700,
                  ),
                ),
        ),
        const SizedBox(height: AppSpacing.xs),
        SizedBox(
          width: 64,
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: active ? theme.colorScheme.primary : AppColors.n400,
              fontWeight: active ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.step,
    required this.lastStep,
    required this.submitting,
    required this.canProceed,
    required this.onBack,
    required this.onNext,
    required this.onValidate,
  });

  final int step;
  final int lastStep;
  final bool submitting;
  final bool canProceed;
  final VoidCallback onBack;
  final VoidCallback onNext;
  final VoidCallback onValidate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isLast = step == lastStep;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            if (step > 0) ...[
              Expanded(
                child: OutlinedButton(
                  onPressed: submitting ? null : onBack,
                  child: Text(l10n.deliveryBack),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
            ],
            Expanded(
              child: ElevatedButton(
                onPressed: isLast
                    ? (submitting ? null : onValidate)
                    : (canProceed ? onNext : null),
                child: submitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.white,
                        ),
                      )
                    : Text(isLast ? l10n.deliveryValidate : l10n.deliveryNext),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ParcelsStep extends StatelessWidget {
  const _ParcelsStep({
    required this.phase,
    required this.parcels,
    required this.failedParcelIds,
    required this.onToggleFailed,
  });

  final DeliveryPhase phase;
  final List<GoodsLine> parcels;
  final Set<String> failedParcelIds;
  final void Function(String id, bool failed) onToggleFailed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final instruction = phase == DeliveryPhase.loading
        ? l10n.deliveryParcelsLoading
        : l10n.deliveryParcelsDelivery;

    if (parcels.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text(instruction, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.waybillNoGoods),
        ],
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: parcels.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              instruction,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          );
        }
        final parcel = parcels[index - 1];
        return _ParcelSelectTile(
          phase: phase,
          parcel: parcel,
          failed: failedParcelIds.contains(parcel.id),
          onChanged: (failed) => onToggleFailed(parcel.id, failed),
        );
      },
    );
  }
}

class _ParcelSelectTile extends StatelessWidget {
  const _ParcelSelectTile({
    required this.phase,
    required this.parcel,
    required this.failed,
    required this.onChanged,
  });

  final DeliveryPhase phase;
  final GoodsLine parcel;
  final bool failed;
  final void Function(bool failed) onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final okLabel = parcelStatusLabel(l10n, phase.targetParcelStatus);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              parcel.description ?? '#${parcel.position + 1}',
              style: Theme.of(context).textTheme.titleSmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (parcel.numberOfPackages != null)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text(
                  '${parcel.numberOfPackages} x ${parcel.packagingType ?? ''}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                ChoiceChip(
                  label: Text(okLabel),
                  selected: !failed,
                  onSelected: (_) => onChanged(false),
                ),
                ChoiceChip(
                  label: Text(l10n.statusFailed),
                  selected: failed,
                  onSelected: (_) => onChanged(true),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PhotoStep extends StatelessWidget {
  const _PhotoStep({
    required this.photo,
    required this.onPick,
    required this.onRemove,
  });

  final XFile? photo;
  final VoidCallback onPick;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(
          l10n.deliveryPhotoInstruction,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: AppSpacing.md),
        if (photo != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Image.file(
              File(photo!.path),
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const _PhotoPlaceholder(),
            ),
          ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onPick,
                icon: const Icon(Icons.add_a_photo_outlined),
                label: Text(
                  photo == null
                      ? l10n.deliveryAddPhoto
                      : l10n.deliveryRetakePhoto,
                ),
              ),
            ),
            if (photo != null) ...[
              const SizedBox(width: AppSpacing.md),
              IconButton(
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline),
                tooltip: l10n.deliveryRemovePhoto,
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      color: AppColors.n100,
      alignment: Alignment.center,
      child: const Icon(Icons.image_outlined, size: 48),
    );
  }
}

class _SignatureStep extends StatelessWidget {
  const _SignatureStep({
    required this.phase,
    required this.signedAt,
    required this.signerNameController,
    required this.placeController,
    required this.signatureController,
  });

  final DeliveryPhase phase;
  final DateTime signedAt;
  final TextEditingController signerNameController;
  final TextEditingController placeController;
  final SignatureController signatureController;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final instruction = phase == DeliveryPhase.loading
        ? l10n.deliverySignatureLoading
        : l10n.deliverySignatureDelivery;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(instruction, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: AppSpacing.xs),
        Text(
          '${l10n.deliverySignedAt}: ${formatInstant(signedAt)}',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.n400),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          controller: signerNameController,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(labelText: l10n.signatureSignerName),
        ),
        const SizedBox(height: AppSpacing.md),
        TextField(
          controller: placeController,
          decoration: InputDecoration(labelText: l10n.signaturePlace),
        ),
        const SizedBox(height: AppSpacing.md),
        SignaturePad(controller: signatureController),
      ],
    );
  }
}

class _ReviewStep extends StatelessWidget {
  const _ReviewStep({
    required this.phase,
    required this.parcels,
    required this.failedParcelIds,
    required this.hasPhoto,
    required this.signerName,
  });

  final DeliveryPhase phase;
  final List<GoodsLine> parcels;
  final Set<String> failedParcelIds;
  final bool hasPhoto;
  final String signerName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final okCount = parcels
        .where((p) => !failedParcelIds.contains(p.id))
        .length;
    final failedCount = failedParcelIds.length;
    final targetLabel = waybillStatusLabel(l10n, phase.targetWaybillStatus);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(
          l10n.deliveryReviewInstruction,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: AppSpacing.md),
        _ReviewRow(
          icon: Icons.inventory_2_outlined,
          label: l10n.deliveryStepParcels,
          value: l10n.deliveryReviewParcels(okCount, failedCount),
        ),
        _ReviewRow(
          icon: Icons.photo_outlined,
          label: l10n.deliveryStepPhoto,
          value: hasPhoto
              ? l10n.deliveryReviewPhotoYes
              : l10n.deliveryReviewPhotoNo,
        ),
        _ReviewRow(
          icon: Icons.draw_outlined,
          label: l10n.deliveryStepSignature,
          value: signerName.isEmpty ? '-' : signerName,
        ),
        _ReviewRow(
          icon: Icons.flag_outlined,
          label: l10n.deliveryReviewNewStatus,
          value: targetLabel,
        ),
      ],
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.n700),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.n400,
                  ),
                ),
                const SizedBox(height: 2),
                Text(value, style: theme.textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
