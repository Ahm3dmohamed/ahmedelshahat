import 'package:flutter_test/flutter_test.dart';
import 'package:ahmedelshahat/main.dart';

void main() {
  testWidgets('PortfolioApp loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const PortfolioApp());
    expect(find.byType(PortfolioApp), findsOneWidget);
  });
}
