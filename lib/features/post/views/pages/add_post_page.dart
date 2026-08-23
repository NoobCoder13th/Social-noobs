import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/const/icon_const.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:social_noobs/core/utils/custom_loader.dart';
import 'package:social_noobs/features/post/controllers/post_controller.dart';
import 'package:social_noobs/features/post/models/post_model.dart';
import 'package:social_noobs/core/utils/image_handler.dart';
import 'package:social_noobs/themes/theme.dart';

class AddPostPage extends ConsumerStatefulWidget {
  const AddPostPage({super.key});

  @override
  ConsumerState<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends ConsumerState<AddPostPage> {
  final TextEditingController _controller = TextEditingController();
  File? _selectedImage;

  void addPostPage() async {
    final uid = ref.read(currentUserProvider);
    if (uid == null) {
      return;
    }

    if (_controller.text.isEmpty) {
      return;
    }
    PostModel postModel = PostModel(
      uid: uid,
      text: _controller.text.trim(),
      imageUrl: '',
    );

    await ref
        .read(postControllerProvider.notifier)
        .addPost(postModel, _selectedImage, context);
  }

  //define image picker method
  void pickImage() async {
    try {
      final file = await ImageHandler().pickImage();
      if (mounted) {
        if (file != null) {
          setState(() {
            _selectedImage = file;
          });
        }
      }
    } catch (e) {
      return;
    }
  }
  //set state value to show in ui the selected image

  @override
  Widget build(BuildContext context) {
    bool isLoading = ref.watch(postControllerProvider).isLoading;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text('Add new Post!')),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(10),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: pickImage,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(30),
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: context.mainBg,
                              border: Border.all(color: context.border),
                            ),
                            child: _selectedImage == null
                                ? Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Text('Add Image +'),
                                      Icon(Icons.image),
                                    ],
                                  )
                                : Image(
                                    image: FileImage(_selectedImage!),
                                    fit: BoxFit.contain,
                                    height: 300,
                                  ),
                          ),

                          if (_selectedImage != null)
                            Positioned(
                              top: 20,
                              left: 40,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedImage = null;
                                  });
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: context.seconBg,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Image.asset(
                                    IconConst.xmark,
                                    width: 20,
                                    height: 20,
                                    color: context.textColor,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            minLines: 1,
                            maxLines: 4,
                            decoration: InputDecoration(
                              hintText: 'Write something...',
                              hintStyle: TextStyle(
                                color: context.textMuted,
                                fontSize: 15,
                              ),
                              filled: true,
                              fillColor: context.mainBg,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 14,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide(
                                  color: context.border,
                                  width: 1,
                                ),
                              ),
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(6),
                                child: IconButton(
                                  onPressed: addPostPage,
                                  style: IconButton.styleFrom(
                                    backgroundColor: context.seconBg,
                                    shape: const CircleBorder(),
                                  ),
                                  icon: isLoading
                                      ? SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CustomLoader().loading(),
                                        )
                                      : Icon(
                                          Icons.arrow_upward_rounded,
                                          size: 20,
                                        ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
