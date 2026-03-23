import 'dart:convert';
import '../models/user_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserModel> getProfile(String token);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final String baseUrl = "http://34.254.56.65/api/v1/driver";

  @override
  Future<UserModel> getProfile(String token) async {
    // Logic to call GET /users/me
    // Check if response.status == "success"
    // return UserModel.fromJson(response.data['data']);
    throw UnimplementedError();
  }
}