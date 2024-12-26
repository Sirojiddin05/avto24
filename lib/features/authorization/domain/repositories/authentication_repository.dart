import 'package:avto_24_navigator_package/core/util/enums/authentication_status.dart';

abstract class AuthenticationRepository {
  Stream<AuthenticationStatus> authenticationStatusStream();
}
