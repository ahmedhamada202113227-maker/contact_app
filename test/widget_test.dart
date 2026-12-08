import 'package:contact_app/features/home/presentation/pages/home_page_view.dart';
import 'package:contact_app/features/home/presentation/widgets/contacts_items_list.dart';
import 'package:contact_app/features/home/presentation/widgets/no_contacts_items_list.dart';
import 'package:contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildTestApp() {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.darkBlue,
      ),
      home: const HomePageView(),
    );
  }

  testWidgets(
    'Shows empty state initially, adds contact via FAB, and deletes back to empty state',
    (WidgetTester tester) async {
      await tester.pumpWidget(buildTestApp());

      expect(find.byType(NoContactsItemsList), findsOneWidget);
      expect(find.byType(ContactsItemsList), findsNothing);
      expect(find.text('There is No Contacts Added Here'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsOneWidget);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.text('Enter user'), findsOneWidget);

      await tester.tap(find.text('Enter user'));
      await tester.pumpAndSettle();
      expect(
        find.text('User Name Is Empty, Please Enter User Name'),
        findsOneWidget,
      );

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter User Name'),
        'Ahmed Ali',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter User Email'),
        'ahmed@route.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter User Phone'),
        '+201234567890',
      );
      await tester.pump();

      await tester.tap(find.text('Enter user'));
      await tester.pumpAndSettle();

      expect(find.byType(NoContactsItemsList), findsNothing);
      expect(find.byType(ContactsItemsList), findsOneWidget);
      expect(find.text('Ahmed Ali'), findsOneWidget);
      expect(find.text('ahmed@route.com'), findsOneWidget);
      expect(find.text('+201234567890'), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsNWidgets(2));

      await tester.ensureVisible(find.text('Delete'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.byType(NoContactsItemsList), findsOneWidget);
      expect(find.byType(ContactsItemsList), findsNothing);
      expect(find.byType(FloatingActionButton), findsOneWidget);
    },
  );

  testWidgets('Delete FAB removes the last added contact', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(buildTestApp());

    Future<void> addContact(String name, String email, String phone) async {
      await tester.tap(find.byType(FloatingActionButton).last);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter User Name'),
        name,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter User Email'),
        email,
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Enter User Phone'),
        phone,
      );
      await tester.tap(find.text('Enter user'));
      await tester.pumpAndSettle();
    }

    await addContact('First User', 'first@route.com', '01000000001');
    await addContact('Second User', 'second@route.com', '01000000002');

    expect(find.text('First User'), findsOneWidget);
    expect(find.text('Second User'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton).first);
    await tester.pumpAndSettle();

    expect(find.text('First User'), findsOneWidget);
    expect(find.text('Second User'), findsNothing);
    expect(find.byType(ContactsItemsList), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton).first);
    await tester.pumpAndSettle();

    expect(find.byType(NoContactsItemsList), findsOneWidget);
  });
}
