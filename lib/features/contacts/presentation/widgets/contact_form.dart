import 'package:contacts_manager/features/contacts/domain/entities/contact.dart';
import 'package:material_ui/material_ui.dart';

typedef ContactSubmit = Future<void> Function(Contact contact);

class ContactForm extends StatefulWidget {
  const ContactForm({required this.onSubmit, this.initialContact, super.key});

  final Contact? initialContact;
  final ContactSubmit onSubmit;

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _firstName;
  late final TextEditingController _lastName;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  bool _saving = false;

  bool get _editing => widget.initialContact != null;

  @override
  void initState() {
    super.initState();
    final contact = widget.initialContact;
    _firstName = TextEditingController(text: contact?.firstName ?? '');
    _lastName = TextEditingController(text: contact?.lastName ?? '');
    _email = TextEditingController(text: contact?.email ?? '');
    _phone = TextEditingController(text: contact?.phone ?? '');
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || !(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    final existing = widget.initialContact;
    final contact = (existing ?? Contact(id: '')).copyWith(
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
    );
    try {
      await widget.onSubmit(contact);
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save contact: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'The essentials',
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 14),
        TextFormField(
          key: const Key('contact_first_name'),
          controller: _firstName,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          maxLength: 80,
          decoration: const InputDecoration(
            labelText: 'First name',
            hintText: 'Required',
            prefixIcon: Icon(Icons.person_outline),
            counterText: '',
          ),
          validator: (value) => value == null || value.trim().isEmpty
              ? 'Enter a first name'
              : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          key: const Key('contact_last_name'),
          controller: _lastName,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          maxLength: 80,
          decoration: const InputDecoration(
            labelText: 'Last name',
            prefixIcon: Icon(Icons.person_outline),
            counterText: '',
          ),
        ),
        const SizedBox(height: 12),
        TextFormField(
          key: const Key('contact_email'),
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autocorrect: false,
          maxLength: 120,
          decoration: const InputDecoration(
            labelText: 'Email address',
            prefixIcon: Icon(Icons.alternate_email),
            counterText: '',
          ),
          validator: (value) {
            final email = value?.trim() ?? '';
            if (email.isEmpty) return 'Enter an email address';
            if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]{2,}$').hasMatch(email)) {
              return 'Enter a valid email address';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          key: const Key('contact_phone'),
          controller: _phone,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.done,
          maxLength: 24,
          decoration: const InputDecoration(
            labelText: 'Phone number',
            hintText: '+1 555 123 4567',
            prefixIcon: Icon(Icons.call_outlined),
            counterText: '',
          ),
          validator: (value) {
            final phone = value?.trim() ?? '';
            if (phone.isEmpty) return 'Enter a phone number';
            final digits = phone.replaceAll(RegExp(r'\D'), '');
            if (!RegExp(r'^\+?[0-9 ()\-.]+$').hasMatch(phone) ||
                digits.length < 7 ||
                digits.length > 15) {
              return 'Enter a valid phone number';
            }
            return null;
          },
          onFieldSubmitted: (_) => _submit(),
        ),
        const SizedBox(height: 26),
        FilledButton.icon(
          key: const Key('contact_save_button'),
          onPressed: _saving ? null : _submit,
          icon: _saving
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Icon(_editing ? Icons.check : Icons.person_add_alt_1),
          label: Text(
            _saving
                ? 'Saving…'
                : _editing
                ? 'Save changes'
                : 'Create contact',
          ),
        ),
      ],
    ),
  );
}
