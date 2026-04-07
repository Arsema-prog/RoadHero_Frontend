import '../entities/user_entity.dart';

abstract class ProfileRepository {
  Future<UserEntity> getProfile();
  Future<void> updateProfile({String? fullName, String? email});
}