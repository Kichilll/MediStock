import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medistock/screens/login/login_screen.dart';
import 'package:provider/provider.dart';

import 'package:medistock/providers/auth_provider.dart';

void main() {
  testWidgets('login screen shows Google sign-in option', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
        ],
        child: const MaterialApp(home: LoginScreen()),
      ),
    );

    expect(find.text('Continue with Google'), findsOneWidget);
  });
}
