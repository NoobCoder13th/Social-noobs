import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/providers/supabase_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final storageServiceProvider = Provider((ref) {
  return StorageService(ref.watch(supaClientProvider));
});

class StorageService {
  final SupabaseClient _client;

  StorageService(this._client);

  Future<String?> uploadToStorage({
    required String bucket,
    required String uid,
    required File file,
  }) async {
    try {
      final path = '$bucket/$uid/${DateTime.now().microsecondsSinceEpoch}.jpg';

      await _client.storage.from(bucket).upload(path, file);

      final imageUrl = _client.storage.from(bucket).getPublicUrl(path);

      print('Uploaded Successfully! Image URL: $imageUrl');
      return imageUrl;
    } catch (e, st) {
      print('Storage Upload Error: $e');
      print(st);
      return null;
    }
  }
}
