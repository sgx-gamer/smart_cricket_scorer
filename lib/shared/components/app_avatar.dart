import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../extensions/string_extensions.dart';

/// Reusable avatar for users/players/teams — supports image, initials
/// fallback, and placeholder, per Avatar Components spec. Uses a plain
/// `Image.network` with an `errorBuilder` fallback rather than
/// `cached_network_image` — that package is deferred to the phase
/// (Player/Team Management) that first needs remote photo caching.
class AppAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final double size;

  const AppAvatar({
    super.key,
    this.imageUrl,
    required this.name,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppColors.primary.withOpacity(0.12),
      child: hasImage
          ? ClipOval(
              child: Image.network(
                imageUrl!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _initialsText(),
              ),
            )
          : _initialsText(),
    );
  }

  Widget _initialsText() {
    return Text(
      name.initials,
      style: TextStyle(
        color: AppColors.primary,
        fontWeight: FontWeight.bold,
        fontSize: size * 0.36,
      ),
    );
  }
}
