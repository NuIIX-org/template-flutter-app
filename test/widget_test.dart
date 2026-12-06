import 'package:flutter_test/flutter_test.dart';

import 'package:project_app/main.dart';

void main() {
  testWidgets('ProjectApp renders title and ready text', (tester) async {
    await tester.pumpWidget(const ProjectApp());
    expect(find.text('<PROJECT_NAME>'), findsOneWidget);
    expect(find.text('<PROJECT_NAME> Ready'), findsOneWidget);
  });
}
