import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('MyBlog home shows app title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyBlogApp());
    await tester.pumpAndSettle();

    expect(find.text('MyBlog'), findsOneWidget);
  });
}
