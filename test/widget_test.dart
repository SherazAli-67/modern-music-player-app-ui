import 'package:flutter_test/flutter_test.dart';
import 'package:modern_music_player_app_ui/main.dart';

void main() {
  testWidgets('App builds', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(MyApp), findsOneWidget);
  });
}
