import 'package:get/get_connect/http/src/exceptions/exceptions.dart';

abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}

class NoParams {}
