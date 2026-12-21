import 'package:flutter/material.dart';
import 'package:transcriptapp/src/shared/widgets/ui/ui.dart';

/// Large avatar with a camera/edit badge.
class ProfileWidget extends StatelessWidget {
  const ProfileWidget({
    super.key,
    required this.imagePath,
    this.name = '',
    this.isEdit = false,
    required this.onClicked,
    this.radius = 56,
  });

  final String imagePath;
  final String name;
  final bool isEdit;
  final VoidCallback onClicked;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onClicked,
        child: Stack(
          children: [
            AppAvatar(photo: imagePath, name: name, radius: radius, ring: true),
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: context.palette.background, width: 3),
                ),
                child: Icon(isEdit ? Icons.photo_camera_rounded : Icons.edit_rounded, color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
