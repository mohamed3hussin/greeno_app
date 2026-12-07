import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:greeno_app/core/errors/exceptions.dart';
import 'package:greeno_app/features/auth/data/models/address_model.dart';
import 'package:greeno_app/features/auth/data/models/user_model.dart';
import 'package:greeno_app/features/profile/data/datasource/profile_remote_data_source.dart';
import 'package:http/http.dart' as http;

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;
  final String cloudName;
  final String uploadPreset;

  ProfileRemoteDataSourceImpl({
    required this.firestore,
    required this.cloudName,
    required this.uploadPreset,
  });
  @override
  Future<void> updateProfile(UserModel user) async{
    try{
      if(user.uid == null || user.uid!.isEmpty){
        throw const AuthException(
          message: 'User ID not found.',
        );
      }
      await firestore.collection('users').doc(user.uid).update({
        'name' : user.name,
        'phone' : user.phone,
        'address' : AddressModel.fromEntity(user.address).toJson(),
        'profileImage' : user.profileImage
      });
    }on FirebaseException catch(e){
      throw ServerException(
        message: e.message ?? 'Failed to update profile'
      );
    }on AuthException{
      rethrow;
    }catch(e){
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<String> uploadProfileImage(String imagePath) async {
    try {
      final url = Uri.parse(
        'https://api.cloudinary.com/v1_1/$cloudName/image/upload',
      );

      final request = http.MultipartRequest('POST', url);

      request.fields['upload_preset'] = uploadPreset;

      request.files.add(
        await http.MultipartFile.fromPath('file', imagePath),
      );

      final streamedResponse = await request.send();

      final response = await http.Response.fromStream(
        streamedResponse,
      );

      final responseData =
      jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode < 200 || response.statusCode >= 300) {
        final error = responseData['error'];

        throw ServerException(
          message: error is Map
              ? error['message']?.toString() ?? 'Image upload failed.'
              : 'Image upload failed.',
        );
      }

      final imageUrl = responseData['secure_url'] as String?;

      if (imageUrl == null || imageUrl.isEmpty) {
        throw const ServerException(
          message: 'Failed to get uploaded image URL.',
        );
      }

      return imageUrl;

    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}