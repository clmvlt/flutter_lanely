import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lanely/features/auth/presentation/screens/login_screen.dart';
import 'package:lanely/l10n/app_localizations.dart';

void main() {
  testWidgets('Login screen renders its fields', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: LoginScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    expect(find.text(l10n.loginTitle), findsWidgets);
    expect(find.text(l10n.companyCodeLabel), findsOneWidget);
    expect(find.text(l10n.identifierLabel), findsOneWidget);
    expect(find.text(l10n.passwordLabel), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(3));
  });
}
