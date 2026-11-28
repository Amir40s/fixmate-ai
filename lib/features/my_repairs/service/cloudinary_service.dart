import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class CloudinaryService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> pickAndUploadImage() async {
    final pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile == null) return null;
    return uploadImage(File(pickedFile.path));
  }

  Future<String> uploadImage(File file) async {
    const cloudName = 'da8trqsqz';
    const uploadPreset = 'ml_default';

    final url = Uri.parse(
      'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
    );

    final request = http.MultipartRequest('POST', url)
      ..fields['upload_preset'] = uploadPreset
      ..files.add(await http.MultipartFile.fromPath('file', file.path));

    final response = await request.send();
    final body = await http.Response.fromStream(response);

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(body.body);
      return data['secure_url'];
    }

    throw HttpException(body.body);
  }
}

final cloudinaryServiceProvider = Provider<CloudinaryService>((ref) {
  return CloudinaryService();
});
