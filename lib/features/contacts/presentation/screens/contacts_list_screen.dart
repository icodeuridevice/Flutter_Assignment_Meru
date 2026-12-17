import 'dart:async';

import 'package:contacts_manager/core/providers.dart';
import 'package:contacts_manager/features/contacts/presentation/widgets/contact_tile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ContactsListScreen extends ConsumerStatefulWidget {
  const ContactsListScreen({super.key});

  @override
  ConsumerState<ContactsListScreen> createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends ConsumerState<ContactsListScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(searchQueryProvider);
    final listState = ref.watch(contactListControllerProvider);
    final contactsState = ref.watch(contactsProvider(query));
    final failedSyncCount =
        ref.watch(failedSyncCountProvider).whenOrNull(data: (count) => count) ??
        0;
    final contacts = contactsState.whenOrNull(data: (value) => value);
    final listController = ref.read(contactListControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contacts'),
        actions: [
          if (failedSyncCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Tooltip(
                  message: '$failedSyncCount contact(s) need attention',
                  child: Chip(
                    avatar: const Icon(Icons.cloud_off_outlined, size: 17),
                    label: Text('$failedSyncCount failed'),
                    visualDensity: VisualDensity.compact,
                    backgroundColor: const Color(0xFFFFE7E2),
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/contacts/new'),
        icon: const Icon(Icons.person_add_alt_1),
        label: const Text('Add contact'),
      ),
      body: RefreshIndicator(
        onRefresh: listController.refresh,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (query.trim().isEmpty &&
                notification.metrics.axis == Axis.vertical &&
                notification.metrics.pixels >=
                    notification.metrics.maxScrollExtent - 260) {
              unawaited(listController.loadNextPage());
            }
            return false;
          },
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: _constrained(
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your people, together.',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'A little space for the people who matter.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 18),
                        TextField(
                          controller: _searchController,
                          onChanged: (value) => ref
                              .read(searchQueryProvider.notifier)
                              .setQuery(value),
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            hintText: 'Search name or email',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: query.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: 'Clear search',
                                    onPressed: () {
                                      _searchController.clear();
                                      ref
                                          .read(searchQueryProvider.notifier)
                                          .setQuery('');
                                    },
                                    icon: const Icon(Icons.close),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (failedSyncCount > 0)
                SliverToBoxAdapter(
                  child: _constrained(
                    _InfoBanner(
                      icon: Icons.sync_problem_outlined,
                      message:
                          '$failedSyncCount contact(s) could not sync yet. They are still saved on this device.',
                      color: const Color(0xFFFFF2DE),
                    ),
                  ),
                ),
              if (contacts == null)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: contactsState.hasError
                        ? _EmptyState(
                            icon: Icons.storage_outlined,
                            title: 'Contacts unavailable',
                            message: 'Your saved contacts could not be read.',
                            actionLabel: 'Retry',
                            onAction: listController.refresh,
                          )
                        : const CircularProgressIndicator(),
                  ),
                )
              else if (contacts.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: _EmptyState(
                    icon: query.isEmpty
                        ? listState.initialError == null
                              ? Icons.people_outline
                              : Icons.wifi_off_outlined
                        : Icons.search_off,
                    title: query.isNotEmpty
                        ? 'No matches'
                        : listState.initialError == null
                        ? 'A fresh start'
                        : 'No saved contacts yet',
                    message: query.isNotEmpty
                        ? 'Try a different name or email address.'
                        : listState.initialError == null
                        ? 'Add someone and keep their details close.'
                        : 'You are offline. Contacts will appear here when saved on this device.',
                    actionLabel: listState.initialError == null
                        ? 'Add a contact'
                        : 'Try again',
                    onAction: listState.initialError == null
                        ? () => context.push('/contacts/new')
                        : listController.refresh,
                  ),
                )
              else ...[
                if (listState.initialError != null && query.isEmpty)
                  SliverToBoxAdapter(
                    child: _constrained(
                      _InfoBanner(
                        icon: Icons.cloud_off_outlined,
                        message: 'Could not refresh. Showing contacts saved on this device.',
                        color: const Color(0xFFE8F0EC),
                      ),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: _constrained(
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                      child: Text(
                        query.isEmpty
                            ? '${contacts.length} ${contacts.length == 1 ? 'contact' : 'contacts'}'
                            : '${contacts.length} ${contacts.length == 1 ? 'match' : 'matches'}',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 110),
                  sliver: SliverList.builder(
                    itemCount: contacts.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 760),
                          child: ContactTile(
                            contact: contacts[index],
                            onTap: () => context.push(
                              '/contacts/${Uri.encodeComponent(contacts[index].id)}',
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
              if (contacts != null &&
                  query.isEmpty &&
                  listState.isLoadingNextPage)
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 110),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
              if (contacts != null && listState.paginationError != null)
                SliverToBoxAdapter(
                  child: Center(
                    child: TextButton.icon(
                      onPressed: listController.loadNextPage,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Could not load more. Tap to retry.'),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _constrained(Widget child) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 800),
      child: child,
    ),
  );
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({
    required this.icon,
    required this.message,
    required this.color,
  });

  final IconData icon;
  final String message;
  final Color color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 19),
          const SizedBox(width: 9),
          Expanded(child: Text(message)),
        ],
      ),
    ),
  );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(32, 20, 32, 90),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 42, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 15),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 7),
        Text(message, textAlign: TextAlign.center),
        const SizedBox(height: 18),
        FilledButton(onPressed: onAction, child: Text(actionLabel)),
      ],
    ),
  );
}
