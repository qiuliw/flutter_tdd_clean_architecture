part of 'number_trivia_bloc.dart';

/// Bloc 产出给 UI 的状态
sealed class NumberTriviaState extends Equatable {
  const NumberTriviaState();

  @override
  List<Object> get props => [];
}

/// 初始 / 空状态
final class Empty extends NumberTriviaState {
  const Empty();
}

/// 加载中
final class Loading extends NumberTriviaState {
  const Loading();
}

/// 加载成功，携带 NumberTrivia
final class Loaded extends NumberTriviaState {
  final NumberTrivia numberTrivia;

  const Loaded({required this.numberTrivia});

  @override
  List<Object> get props => [numberTrivia];
}

/// 失败，携带错误文案
final class Error extends NumberTriviaState {
  final String message;

  const Error({required this.message});

  @override
  List<Object> get props => [message];
}
