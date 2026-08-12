import 'package:flutter_test/flutter_test.dart';

import 'package:membership_card/main.dart';

void main() {
  testWidgets('Membership card shows member name and org link button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MembershipCardApp());
    await tester.pump();

    expect(find.text('Johnmarc Jayme'), findsOneWidget);
    expect(find.text('Visit Organization Page'), findsOneWidget);
  });
}
