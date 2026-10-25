import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/membership_packages_entity.dart';
import '../../domain/repositories/membership_packages_repository.dart';
import '../data_sources/membership_packages_data_source.dart';

class MembershipPackagesRepositoryImplement implements MembershipPackagesRepository {
  final MembershipPackagesDataSource dataSource;

  MembershipPackagesRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<MembershipPackagesEntity>>> getUsers() async {
  //   try {
  //     final result = await dataSource.getUsers();
  //     return right(result);
  //   } on DioException catch (e) {
  //     return left(ServerFailure(e.message ?? 'Server error'));
  //   } catch (e) {
  //     return left(ServerFailure('Unexpected error: ${e.toString()}'));
  //   }
  // }
}
