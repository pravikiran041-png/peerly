import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:path/path.dart' as p;

class StorageRepository {
  final SupabaseClient _client = Supabase.instance.client;

  Future<String?> uploadImage(File file, String bucket) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}${p.extension(file.path)}';
      final filePath = fileName;

      await _client.storage.from(bucket).upload(filePath, file);

      final String publicUrl = _client.storage.from(bucket).getPublicUrl(filePath);
      return publicUrl;
    } catch (e) {
      print('Error uploading image: $e');
      return null;
    }
  }
}
