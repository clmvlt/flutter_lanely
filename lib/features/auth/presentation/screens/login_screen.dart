import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lanely/core/config/flavor.dart';
import 'package:lanely/core/network/api_error.dart';
import 'package:lanely/core/providers.dart';
import 'package:lanely/core/theme/app_colors.dart';
import 'package:lanely/core/theme/app_spacing.dart';
import 'package:lanely/core/widgets/app_button.dart';
import 'package:lanely/features/auth/data/google_auth_service.dart';
import 'package:lanely/features/auth/presentation/auth_controller.dart';
import 'package:lanely/features/auth/presentation/screens/company_code_scanner_screen.dart';
import 'package:lanely/l10n/app_localizations.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _companyCodeController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  Map<String, String> _fieldErrors = {};

  @override
  void dispose() {
    _companyCodeController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _clearFieldError(String field) {
    if (_fieldErrors.containsKey(field)) {
      setState(() => _fieldErrors = {..._fieldErrors}..remove(field));
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context)!;

    final companyCode = _companyCodeController.text.trim();
    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    final errors = <String, String>{};
    if (companyCode.isEmpty) errors['companyCode'] = l10n.fieldRequired;
    if (username.isEmpty) errors['username'] = l10n.fieldRequired;
    if (password.isEmpty) errors['password'] = l10n.fieldRequired;
    if (errors.isNotEmpty) {
      setState(() => _fieldErrors = errors);
      return;
    }

    setState(() => _fieldErrors = {});

    try {
      await ref
          .read(authControllerProvider.notifier)
          .login(
            companyCode: companyCode,
            username: username,
            password: password,
          );
    } on ApiError catch (error) {
      if (!mounted) return;
      final serverErrors = <String, String>{
        for (final fieldError in error.fieldErrors)
          fieldError.field: fieldError.message,
      };
      setState(() => _fieldErrors = serverErrors);
      _showMessage(error.isNetworkError ? l10n.errorNetwork : error.message);
    } catch (_) {
      if (!mounted) return;
      _showMessage(l10n.loginFailed);
    }
  }

  Future<void> _signInWithGoogle() async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context)!;

    final companyCode = _companyCodeController.text.trim();
    if (companyCode.isEmpty) {
      setState(() => _fieldErrors = {'companyCode': l10n.fieldRequired});
      return;
    }

    setState(() => _fieldErrors = {});

    try {
      await ref
          .read(authControllerProvider.notifier)
          .loginWithGoogle(companyCode: companyCode);
    } on GoogleSignInCancelled {
      return;
    } on ApiError catch (error) {
      if (!mounted) return;
      _showMessage(error.isNetworkError ? l10n.errorNetwork : error.message);
    } catch (_) {
      if (!mounted) return;
      _showMessage(l10n.googleSignInFailed);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _scanCompanyCode() async {
    FocusScope.of(context).unfocus();
    final code = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const CompanyCodeScannerScreen()),
    );
    if (code == null || code.isEmpty) return;
    _companyCodeController.text = code;
    _clearFieldError('companyCode');
  }

  Future<void> _openEnvironmentPicker() async {
    final l10n = AppLocalizations.of(context)!;
    final current = ref.read(appConfigProvider).flavor;

    final selected = await showModalBottomSheet<Flavor>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.environmentPickerTitle,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.environmentPickerSubtitle,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: AppColors.n400),
                    ),
                  ],
                ),
              ),
              for (final flavor in _selectableFlavors)
                ListTile(
                  title: Text(flavor.label),
                  trailing: flavor == current
                      ? const Icon(Icons.check, color: AppColors.primary)
                      : null,
                  onTap: () => Navigator.of(context).pop(flavor),
                ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        );
      },
    );

    if (selected == null || selected == current) return;

    await ref.read(authTokenStoreProvider).clear();
    await ref.read(environmentOverrideProvider.notifier).select(selected);

    if (!mounted) return;
    _showMessage(l10n.environmentSwitched(selected.label));
  }

  List<Flavor> get _selectableFlavors {
    return const [Flavor.beta, Flavor.demo, Flavor.prod];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isLoading = ref.watch(
      authControllerProvider.select((state) => state.isAuthenticating),
    );
    final flavor = ref.watch(
      appConfigProvider.select((config) => config.flavor),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _LoginHeader(
                    title: l10n.loginTitle,
                    subtitle: l10n.loginSubtitle,
                    flavor: flavor,
                    onSecretTap: _openEnvironmentPicker,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  TextField(
                    controller: _companyCodeController,
                    textInputAction: TextInputAction.next,
                    autocorrect: false,
                    enableSuggestions: false,
                    enabled: !isLoading,
                    onChanged: (_) => _clearFieldError('companyCode'),
                    decoration: InputDecoration(
                      labelText: l10n.companyCodeLabel,
                      hintText: l10n.companyCodeHint,
                      prefixIcon: const Icon(Icons.apartment_outlined),
                      errorText: _fieldErrors['companyCode'],
                      suffixIcon: IconButton(
                        onPressed: isLoading ? null : _scanCompanyCode,
                        icon: const Icon(Icons.qr_code_scanner),
                        tooltip: l10n.scanCompanyCodeTooltip,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _usernameController,
                    textInputAction: TextInputAction.next,
                    autocorrect: false,
                    enableSuggestions: false,
                    enabled: !isLoading,
                    onChanged: (_) => _clearFieldError('username'),
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: l10n.identifierLabel,
                      hintText: l10n.identifierHint,
                      prefixIcon: const Icon(Icons.person_outline),
                      errorText: _fieldErrors['username'],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    autocorrect: false,
                    enableSuggestions: false,
                    enabled: !isLoading,
                    onChanged: (_) => _clearFieldError('password'),
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: l10n.passwordLabel,
                      hintText: l10n.passwordHint,
                      prefixIcon: const Icon(Icons.lock_outline),
                      errorText: _fieldErrors['password'],
                      suffixIcon: IconButton(
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                        ),
                        tooltip: _obscurePassword
                            ? l10n.showPassword
                            : l10n.hidePassword,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  AppButton(
                    label: l10n.signInButton,
                    onPressed: isLoading ? null : _submit,
                    isLoading: isLoading,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _OrDivider(label: l10n.orDivider),
                  const SizedBox(height: AppSpacing.xl),
                  AppButton(
                    label: l10n.signInWithGoogle,
                    icon: Icons.account_circle_outlined,
                    variant: AppButtonVariant.outline,
                    onPressed: isLoading ? null : _signInWithGoogle,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.n400),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

class _LoginHeader extends StatelessWidget {
  const _LoginHeader({
    required this.title,
    required this.subtitle,
    required this.flavor,
    required this.onSecretTap,
  });

  final String title;
  final String subtitle;
  final Flavor flavor;
  final VoidCallback onSecretTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onLongPress: onSecretTap,
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(AppRadius.xl),
              ),
              child: Icon(
                Icons.local_shipping_outlined,
                color: colorScheme.onPrimary,
                size: 34,
              ),
            ),
          ),
        ),
        if (!flavor.isProd) ...[
          const SizedBox(height: AppSpacing.md),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.n100,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Text(
                flavor.label.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppColors.n400,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.n400),
        ),
      ],
    );
  }
}
