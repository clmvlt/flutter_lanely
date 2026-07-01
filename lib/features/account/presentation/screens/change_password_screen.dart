import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/utils/error_message.dart';
import 'package:lanely/features/account/presentation/account_providers.dart';
import 'package:lanely/l10n/app_localizations.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _submitting = false;
  Map<String, String> _fieldErrors = {};

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context)!;

    final current = _currentController.text;
    final next = _newController.text;
    final confirm = _confirmController.text;

    final errors = <String, String>{};
    if (current.isEmpty) errors['current'] = l10n.fieldRequired;
    if (next.length < 8 || next.length > 100) {
      errors['new'] = l10n.passwordTooShort;
    }
    if (confirm != next) errors['confirm'] = l10n.passwordMismatch;
    if (errors.isNotEmpty) {
      setState(() => _fieldErrors = errors);
      return;
    }

    setState(() {
      _fieldErrors = {};
      _submitting = true;
    });

    try {
      await ref
          .read(accountApiProvider)
          .changePassword(currentPassword: current, newPassword: next);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.passwordChanged)));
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

    return Scaffold(
      appBar: AppBar(title: Text(l10n.accountChangePassword)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            TextField(
              controller: _currentController,
              obscureText: true,
              enabled: !_submitting,
              decoration: InputDecoration(
                labelText: l10n.passwordCurrent,
                errorText: _fieldErrors['current'],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _newController,
              obscureText: true,
              enabled: !_submitting,
              decoration: InputDecoration(
                labelText: l10n.passwordNew,
                errorText: _fieldErrors['new'],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextField(
              controller: _confirmController,
              obscureText: true,
              enabled: !_submitting,
              decoration: InputDecoration(
                labelText: l10n.passwordConfirm,
                errorText: _fieldErrors['confirm'],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            ElevatedButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.passwordSubmit),
            ),
          ],
        ),
      ),
    );
  }
}
