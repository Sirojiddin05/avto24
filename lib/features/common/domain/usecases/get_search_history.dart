import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/generic_pagination.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/search_history_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/search_history_repository.dart';

class GetSearchHistoryUseCase extends UseCase<GenericPagination<SearchHistoryEntity>, NoParams> {
  final SearchHistoryRepository repository;

  GetSearchHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, GenericPagination<SearchHistoryEntity>>> call(NoParams params) async {
    return await repository.getSearchHistory();
  }
}
