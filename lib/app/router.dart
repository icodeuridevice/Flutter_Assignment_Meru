import 'package:contacts_manager/features/contacts/presentation/screens/contact_detail_screen.dart';
import 'package:contacts_manager/features/contacts/presentation/screens/contact_editor_screen.dart';
import 'package:contacts_manager/features/contacts/presentation/screens/contacts_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const ContactsListScreen(),
      ),
      GoRoute(
        path: '/contacts/new',
        builder: (context, state) => const ContactEditorScreen(),
      ),
      GoRoute(
        path: '/contacts/:id',
        builder: (context, state) =>
            ContactDetailScreen(contactId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/contacts/:id/edit',
        builder: (context, state) =>
            ContactEditorScreen(contactId: state.pathParameters['id']),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
