import 'package:flutter_test/flutter_test.dart';
import 'package:isolate_data/app/app.dart';
import 'package:isolate_data/injection/injection_container.dart';

void main() {
  setUpAll(() {
    init();
  });

  testWidgets('app shows data processing screen', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.text('Data Processor'), findsOneWidget);
  });
}
