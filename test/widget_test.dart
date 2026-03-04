import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:paintone/core/theme/app_colors.dart';
import 'package:paintone/core/theme/app_theme.dart';

void main() {
  testWidgets('App theme is properly configured', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const Scaffold(
            body: Center(child: Text('PaintOne')),
          ),
        ),
      ),
    );

    expect(find.text('PaintOne'), findsOneWidget);
  });

  testWidgets('AppColors has correct kid palette count',
      (WidgetTester tester) async {
    expect(AppColors.kidPalette.length, 16);
  });

  testWidgets('AppTheme uses correct primary color',
      (WidgetTester tester) async {
    expect(AppTheme.lightTheme.colorScheme.primary, AppColors.brandPrimary);
  });
}
