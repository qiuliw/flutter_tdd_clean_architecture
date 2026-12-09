part of 'number_trivia_bloc.dart';

/// UI 派发给 Bloc 的事件
sealed class NumberTriviaEvent extends Equatable {
  const NumberTriviaEvent();

  @override
  List<Object> get props => [];
}

/// 查询具体数字 trivia；numberString 来自 TextField，类型保持 String
final class GetTriviaForConcreteNumber extends NumberTriviaEvent {
  final String numberString;

  const GetTriviaForConcreteNumber(this.numberString);

  @override
  List<Object> get props => [numberString];
}

/// 查询随机数字 trivia
final class GetTriviaForRandomNumber extends NumberTriviaEvent {
  const GetTriviaForRandomNumber();
}
