import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/change_profile_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

abstract class AccountRepository {
  Future<Either<Failure, UserData>> getAccountUser(String accessToken);
  Future<Either<Failure, ChangeProfileModel>> changeProfile(
    String accessToken,
    String email,
    String fullName,
    String dateBirth,
    String placeBirth,
    String address,
    String phone,
    File? imageProfile,
  );
}
