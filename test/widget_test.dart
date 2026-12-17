import 'dart:async';

import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/presentation/widgets/contact_form.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('contact form validates fields and prevents duplicate saves', (
    tester,
  ) async {
    final saveCompleter = Completer<void>();
    var saveCount = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: ContactForm(
              onSubmit: (Contact contact) {
                saveCount++;
                return saveCompleter.future;
              },
            ),
          ),
        ),
      ),
    );

    final saveButton = find.byKey(const Key('contact_save_button'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();
    expect(find.text('Enter a first name'), findsOneWidget);
    expect(find.text('Enter an email address'), findsOneWidget);
    expect(find.text('Enter a phone number'), findsOneWidget);
    expect(saveCount, 0);

    await tester.enterText(find.byKey(const Key('contact_first_name')), 'Ada');
    await tester.enterText(
      find.byKey(const Key('contact_email')),
      'not-an-email',
    );
    await tester.enterText(find.byKey(const Key('contact_phone')), '123');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();
    expect(find.text('Enter a valid email address'), findsOneWidget);
    expect(find.text('Enter a valid phone number'), findsOneWidget);
    expect(saveCount, 0);

    await tester.enterText(
      find.byKey(const Key('contact_email')),
      'ada@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('contact_phone')),
      '+1 555 123 4567',
    );
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();
    await tester.tap(saveButton);
    await tester.pump();

    expect(saveCount, 1);
    expect(find.text('Saving…'), findsOneWidget);

    saveCompleter.complete();
    await tester.pump();
    expect(find.text('Saving…'), findsNothing);
  });
}
