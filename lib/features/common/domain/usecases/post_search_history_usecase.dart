import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/data/models/search_history_model.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/search_history_repository.dart';

class PostSearchHistoryUseCase extends UseCase<SearchHistoryModel, int> {
  final SearchHistoryRepository repository;

  PostSearchHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, SearchHistoryModel>> call(int params) async {
    return await repository.postSearchHistory(params);
  }
}
