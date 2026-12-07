import 'package:flutter_test/flutter_test.dart';
import 'package:munache_sports/main.dart';

void main() {
  testWidgets('shows the prototype home and switches language', (tester) async {
    await tester.pumpWidget(const MunacheSportsApp());

    expect(find.text('Tudo sobre o desporto, num só lugar.'), findsOneWidget);
    expect(find.text('não dados em direto.'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Everything about sports, in one place.'), findsOneWidget);
    expect(find.text('Upcoming match • Sample'), findsOneWidget);
  });

  testWidgets('navigates to the sample fixtures', (tester) async {
    await tester.pumpWidget(const MunacheSportsApp());

    await tester.tap(find.text('Jogos'));
    await tester.pumpAndSettle();

    expect(find.text('Calendário de jogos'), findsOneWidget);
    expect(find.text('Real Madrid'), findsOneWidget);
    expect(find.text('Barcelona'), findsOneWidget);
  });
}
