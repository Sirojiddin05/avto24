import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/usecases/base_usecase.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/repositories/search_history_repository.dart';

class DeleteAllSearchHistoryUseCase extends UseCase<void, NoParams> {
  final SearchHistoryRepository repository;

  DeleteAllSearchHistoryUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.deleteAllSearchHistory();
  }
}
