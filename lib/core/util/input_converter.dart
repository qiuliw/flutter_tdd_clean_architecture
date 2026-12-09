import 'package:dartz/dartz.dart';

import '../error/failures.dart';

/// 把 UI 输入的 String 转成无符号整数，避免转换逻辑进 Widget / Domain
class InputConverter {
  Either<Failure, int> stringToUnsignedInteger(String str) {
    try {
      final integer = int.parse(str);
      // 负数视为无效输入
      if (integer < 0) throw const FormatException();
      return Right(integer);
    } on FormatException {
      return Left(InvalidInputFailure());
    }
  }
}

class InvalidInputFailure extends Failure {
  @override
  List<Object?> get props => [];
}
