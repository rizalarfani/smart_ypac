import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/change_profile_model.dart';
import 'package:smart_ypac/app/domain/repositories/account_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class ChangeProfileUsercase {
  final AccountRepository repository;

  ChangeProfileUsercase({required this.repository});

  Future<Either<Failure, ChangeProfileModel>> execute(
    String accessToken,
    String email,
    String fullName,
    String dateBirth,
    String placeBirth,
    String address,
    String phone,
    File? imageProfile,
  ) async {
    return repository.changeProfile(
      accessToken,
      email,
      fullName,
      dateBirth,
      placeBirth,
      address,
      phone,
      imageProfile,
    );
  }
}
