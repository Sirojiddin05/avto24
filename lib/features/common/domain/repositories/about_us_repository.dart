import 'package:avto_24_navigator_package/core/error/failure_handler.dart';
import 'package:avto_24_navigator_package/core/util/either.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/about_us_entity.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/help_entity.dart';

abstract class AboutUsRepository {
  Future<Either<Failure, HelpEntity>> getHelp();

  Future<Either<Failure, AboutUsEntity>> getAboutUs();

  Future<Either<Failure, String>> getTelegramLink();
}
