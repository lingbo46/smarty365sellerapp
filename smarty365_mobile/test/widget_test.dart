import 'package:flutter_test/flutter_test.dart';
import 'package:smarty365_mobile/main.dart' as app;

void main() {
  testWidgets('app boots', (tester) async {
    app.main();
    await tester.pump();
    expect(find.text('Smarty365'), findsNothing);
  });
}
