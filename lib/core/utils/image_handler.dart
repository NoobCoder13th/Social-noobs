import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';

class ImageHandler {
  Future<File?> pickImage() async {
    final imagePicker = ImagePicker();

    final file = await imagePicker.pickImage(source: ImageSource.gallery);

    if (file == null) {
      return null;
    }

    try {
      final compressed = await FlutterImageCompress.compressAndGetFile(
        file.path,
        '${file.path}_compressed.jpg',
        quality: 80,
      );

      if (compressed != null) {
        return File(compressed.path);
      }

      return File(file.path);
    } catch (e) {
      print('Compression failed: $e');
      return File(file.path);
    }
  }
}
