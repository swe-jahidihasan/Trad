import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/help_center_entity.dart';
import '../../domain/repositories/help_center_repository.dart';
import '../data_sources/help_center_data_source.dart';

class HelpCenterRepositoryImplement implements HelpCenterRepository {
  final HelpCenterDataSource dataSource;

  HelpCenterRepositoryImplement({required this.dataSource});

  // TODO: Implement Repository methods
  // @override
  // Future<Either<Failure, List<HelpCenterEntity>>> getUsers() async {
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
