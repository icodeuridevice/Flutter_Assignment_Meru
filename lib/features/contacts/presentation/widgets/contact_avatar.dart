import 'package:material_ui/material_ui.dart';

class ContactAvatar extends StatelessWidget {
  const ContactAvatar({
    required this.name,
    this.imageUrl,
    this.radius = 26,
    super.key,
  });

  final String name;
  final String? imageUrl;
  final double radius;

  String get _initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty);
    final values = parts
        .take(2)
        .map((part) => part.characters.first.toUpperCase());
    return values.join().isEmpty ? '?' : values.join();
  }

  @override
  Widget build(BuildContext context) {
    final url = imageUrl?.trim();
    final fallback = CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFDCE9E3),
      child: Text(
        _initials,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
    if (url == null || url.isEmpty) return fallback;

    return ClipOval(
      child: Image.network(
        url,
        width: radius * 2,
        height: radius * 2,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => fallback,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : SizedBox.square(
                dimension: radius * 2,
                child: Center(
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    value: progress.expectedTotalBytes == null
                        ? null
                        : progress.cumulativeBytesLoaded /
                              progress.expectedTotalBytes!,
                  ),
                ),
              ),
      ),
    );
  }
}
