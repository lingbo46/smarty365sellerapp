import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smarty365_app/main.dart';

void main() {
  testWidgets('shows login and opens workbench', (tester) async {
    await tester.pumpWidget(const Smarty365App());

    expect(find.text('客户移动工作台'), findsOneWidget);
    expect(find.text('登录'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, '登录'));
    await tester.pumpAndSettle();

    expect(find.text('Smarty365'), findsOneWidget);
    expect(find.text('常用功能'), findsOneWidget);
    expect(find.text('Print Pilot'), findsOneWidget);
  });
}
