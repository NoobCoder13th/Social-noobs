import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/utils/image_handler.dart';
import 'package:social_noobs/core/widgets/user_avatar.dart';
import 'package:social_noobs/features/profile/controller/theme_controller.dart';
import 'package:social_noobs/themes/theme.dart';

class EditProfileBottomSheet extends ConsumerStatefulWidget {
  final String? currentName;
  final String? currentAvatarUrl;
  final Function(String name, File? newAvatarFile) onSave;

  const EditProfileBottomSheet({
    super.key,
    this.currentName,
    this.currentAvatarUrl,
    required this.onSave,
  });

  @override
  ConsumerState<EditProfileBottomSheet> createState() =>
      _EditProfileBottomSheetState();
}

class _EditProfileBottomSheetState
    extends ConsumerState<EditProfileBottomSheet> {
  late final TextEditingController _nameController;
  File? _selectedImage;
  final _imageHandler = ImageHandler();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.currentName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final image = await _imageHandler.pickImage();
    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final isDark = ref.watch(themeNotifierProvider) == 'dark';

    return Container(
      color: context.seconBg,
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: bottomInset + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: context.textColor,
                ),
              ),
              IconButton(
                icon: Icon(Icons.close, color: context.textColor),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Avatar Display
          Center(
            child: Stack(
              children: [
                _selectedImage != null
                    ? CircleAvatar(
                        radius: 45,
                        backgroundImage: FileImage(_selectedImage!),
                      )
                    : UserAvatar(avatarUrl: widget.currentAvatarUrl, size: 90),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: InkWell(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: context.mainBg,
                      child: Icon(
                        Icons.camera_alt,
                        size: 18,
                        color: context.textColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Name Input
          TextField(
            controller: _nameController,
            style: TextStyle(color: context.textColor),
            decoration: InputDecoration(
              labelText: 'Name',
              labelStyle: TextStyle(color: context.textMuted),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: context.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: context.textColor),
              ),
              filled: true,
              fillColor: context.mainBg,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: context.mainBg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: context.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isDark ? 'Dark Mode' : 'Light Mode',
                  style: TextStyle(color: context.textColor),
                ),
                Switch(
                  value: isDark,
                  activeColor: context.textColor,
                  onChanged: (val) {
                    // 2. Toggle global theme state directly
                    ref.read(themeNotifierProvider.notifier).toggleTheme(val);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: context.mainBg,
              foregroundColor: context.textColor,
              side: BorderSide(color: context.border),
            ),
            onPressed: () {
              widget.onSave(_nameController.text.trim(), _selectedImage);
              Navigator.pop(context);
            },
            child: const Text('Save Changes'),
          ),
        ],
      ),
    );
  }
}
