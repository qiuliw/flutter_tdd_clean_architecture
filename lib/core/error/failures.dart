import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  // Failure([List properties = const <dynamic>[]]) : super(properties);
  const Failure();

  // super 需要一层层传递，很麻烦，不独立，props 是独立的接口契约，getter 单独更独立可以实现时候再写
  // @override
  // List<Object?> get props => [];
}

// General failures
class ServerFailure extends Failure {
  @override
  List<Object?> get props => [];
}

class CacheFailure extends Failure {
  @override
  List<Object?> get props => [];
}
