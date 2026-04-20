import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hzseek/main.dart';

void main() {
  testWidgets('App renders permission page', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: HzSeekApp()));
    await tester.pumpAndSettle();

    expect(find.text('HzSeek'), findsOneWidget);
    expect(find.text('Microphone Access Required'), findsOneWidget);
  });
}
