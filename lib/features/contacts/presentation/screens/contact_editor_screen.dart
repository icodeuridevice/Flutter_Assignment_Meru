import 'package:contacts_manager/core/providers.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/presentation/widgets/contact_form.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ContactEditorScreen extends ConsumerWidget {
  const ContactEditorScreen({this.contactId, super.key});

  final String? contactId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactAsync = contactId == null
        ? null
        : ref.watch(contactProvider(contactId!));

    return Scaffold(
      appBar: AppBar(
        title: Text(contactId == null ? 'New contact' : 'Edit contact'),
      ),
      body: contactId == null
          ? _form(context, ref, null)
          : contactAsync!.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) =>
                  Center(child: Text('Could not load this contact: $error')),
              data: (contact) => contact == null
                  ? const Center(
                      child: Text('This contact is no longer available.'),
                    )
                  : _form(context, ref, contact),
            ),
    );
  }

  Widget _form(BuildContext context, WidgetRef ref, Contact? contact) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 560),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
        child: ContactForm(
          initialContact: contact,
          onSubmit: (value) async {
            if (contactId == null) {
              final id = await ref
                  .read(createContactUseCaseProvider)
                  .call(value);
              if (context.mounted) {
                context.go('/contacts/${Uri.encodeComponent(id)}');
              }
            } else {
              await ref.read(updateContactUseCaseProvider).call(value);
              if (context.mounted) {
                context.go('/contacts/${Uri.encodeComponent(contactId!)}');
              }
            }
          },
        ),
      ),
    ),
  );
}
