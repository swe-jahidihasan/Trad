import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/settings_entity.dart';
import '../repositories/settings_repository.dart';

class SettingsUseCase {
  final SettingsRepository repository;

  SettingsUseCase({required this.repository});

  // TODO: Define UseCase methods here
  // Future<Either<Failure, List<SettingsEntity>>> getUsers() async {
  //   return await repository.getUsers();
  // }
}
