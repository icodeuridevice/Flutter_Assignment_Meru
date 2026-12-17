import 'package:contacts_manager/core/providers.dart';
import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:contacts_manager/features/contacts/presentation/widgets/contact_avatar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ContactDetailScreen extends ConsumerWidget {
  const ContactDetailScreen({required this.contactId, super.key});

  final String contactId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactAsync = ref.watch(contactProvider(contactId));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact details'),
        actions: [
          IconButton(
            tooltip: 'Edit contact',
            onPressed: () => context.push(
              '/contacts/${Uri.encodeComponent(contactId)}/edit',
            ),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            tooltip: 'Delete contact',
            onPressed: () => _confirmDelete(context, ref),
            icon: const Icon(Icons.delete_outline),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: contactAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Could not load this contact: $error'),
          ),
        ),
        data: (contact) => contact == null
            ? const Center(child: Text('This contact is no longer available.'))
            : _ContactDetails(contact: contact),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.delete_outline),
        title: const Text('Delete this contact?'),
        content: const Text(
          'The contact will disappear from your list and sync when you are online.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (shouldDelete != true) return;

    try {
      await ref.read(deleteContactUseCaseProvider).call(contactId);
      if (context.mounted) context.pop();
    } on Object catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not delete contact: $error')),
        );
      }
    }
  }
}

class _ContactDetails extends StatelessWidget {
  const _ContactDetails({required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
          children: [
            Card(
              color: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: const BorderSide(color: Color(0xFFE8EBE6)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    ContactAvatar(
                      name: contact.fullName,
                      imageUrl: contact.image,
                      radius: 46,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      contact.fullName.isEmpty
                          ? 'Unnamed contact'
                          : contact.fullName,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (contact.companyTitle?.isNotEmpty ?? false) ...[
                      const SizedBox(height: 5),
                      Text(
                        contact.companyTitle!,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    const SizedBox(height: 13),
                    _SyncLabel(status: contact.syncStatus),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            _Section(
              title: 'Contact',
              children: [
                _DetailRow(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: contact.email,
                ),
                _DetailRow(
                  icon: Icons.call_outlined,
                  label: 'Phone',
                  value: contact.phone,
                ),
              ],
            ),
            if ([
              contact.address,
              contact.city,
              contact.state,
              contact.country,
            ].any((value) => value?.isNotEmpty ?? false)) ...[
              const SizedBox(height: 14),
              _Section(
                title: 'Address',
                children: [
                  _DetailRow(
                    icon: Icons.location_on_outlined,
                    label: 'Street',
                    value: contact.address ?? '',
                  ),
                  _DetailRow(
                    icon: Icons.location_city_outlined,
                    label: 'City',
                    value: contact.city ?? '',
                  ),
                  _DetailRow(
                    icon: Icons.map_outlined,
                    label: 'State / region',
                    value: contact.state ?? '',
                  ),
                  _DetailRow(
                    icon: Icons.markunread_mailbox_outlined,
                    label: 'Postal code',
                    value: contact.postalCode ?? '',
                  ),
                  _DetailRow(
                    icon: Icons.public_outlined,
                    label: 'Country',
                    value: contact.country ?? '',
                  ),
                ],
              ),
            ],
            if ([
              contact.companyName,
              contact.companyDepartment,
            ].any((value) => value?.isNotEmpty ?? false)) ...[
              const SizedBox(height: 14),
              _Section(
                title: 'Work',
                children: [
                  _DetailRow(
                    icon: Icons.business_outlined,
                    label: 'Company',
                    value: contact.companyName ?? '',
                  ),
                  _DetailRow(
                    icon: Icons.groups_outlined,
                    label: 'Department',
                    value: contact.companyDepartment ?? '',
                  ),
                ],
              ),
            ],
            if (contact.age != null ||
                contact.gender?.isNotEmpty == true ||
                contact.birthDate?.isNotEmpty == true) ...[
              const SizedBox(height: 14),
              _Section(
                title: 'About',
                children: [
                  _DetailRow(
                    icon: Icons.cake_outlined,
                    label: 'Age',
                    value: contact.age?.toString() ?? '',
                  ),
                  _DetailRow(
                    icon: Icons.person_outline,
                    label: 'Gender',
                    value: contact.gender ?? '',
                  ),
                  _DetailRow(
                    icon: Icons.event_outlined,
                    label: 'Birthday',
                    value: contact.birthDate ?? '',
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(color: Color(0xFFE8EBE6)),
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(18, 15, 18, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    ),
  );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    if (value.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          SizedBox(
            width: 108,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: SelectableText(value)),
        ],
      ),
    );
  }
}

class _SyncLabel extends StatelessWidget {
  const _SyncLabel({required this.status});

  final SyncStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, icon) = switch (status) {
      SyncStatus.synced => ('Saved and synced', Icons.cloud_done_outlined),
      SyncStatus.pending => (
        'Saved · waiting to sync',
        Icons.cloud_upload_outlined,
      ),
      SyncStatus.failed => (
        'Saved · sync needs attention',
        Icons.cloud_off_outlined,
      ),
    };
    return Chip(
      avatar: Icon(icon, size: 17),
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}
