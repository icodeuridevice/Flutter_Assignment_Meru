import 'package:contacts_manager/core/providers.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/presentation/screens/contacts_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestContactListController extends ContactListController {
  _TestContactListController(this.initialState);

  final ContactListUiState initialState;

  @override
  ContactListUiState build() => initialState;

  @override
  Future<void> refresh() async {}

  @override
  Future<void> loadNextPage() async {}
}

void main() {
  testWidgets('long names fit on a narrow, scaled screen', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final contact = Contact(
      id: 'remote:1',
      remoteId: 1,
      firstName: List.filled(80, 'A').join(),
      lastName: List.filled(80, 'Longname').join(),
      email: 'very.long.address@example.domain',
      phone: '+1 555 123 4567',
    );
    final state = const ContactListUiState(
      isInitialLoading: false,
      hasMore: false,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsProvider('').overrideWith((ref) => Stream.value([contact])),
          failedSyncCountProvider.overrideWith((ref) => Stream.value(0)),
          contactListControllerProvider.overrideWith(
            () => _TestContactListController(state),
          ),
        ],
        child: MaterialApp(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(1.5)),
            child: child!,
          ),
          home: const ContactsListScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.textContaining('AAAAAAAA'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty first launch after offline failure shows a retry state', (
    tester,
  ) async {
    final state = const ContactListUiState(
      isInitialLoading: false,
      hasMore: false,
      initialError: 'No network connection is available.',
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          contactsProvider('').overrideWith((ref) => Stream.value([])),
          failedSyncCountProvider.overrideWith((ref) => Stream.value(0)),
          contactListControllerProvider.overrideWith(
            () => _TestContactListController(state),
          ),
        ],
        child: const MaterialApp(home: ContactsListScreen()),
      ),
    );
    await tester.pump();

    expect(find.text('No saved contacts yet'), findsOneWidget);
    expect(find.textContaining('You are offline'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
