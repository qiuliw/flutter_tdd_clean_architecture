import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tdd_clean_architecture/features/number_trivia/domain/entities/number_trivia.dart';

part 'number_trivia_event.dart';
part 'number_trivia_state.dart';

/// Presentation Logic：收 Event → 调 Use Case → 发 State（实现见 ch11）
class NumberTriviaBloc extends Bloc<NumberTriviaEvent, NumberTriviaState> {
  NumberTriviaBloc() : super(const Empty()) {
    // event -> handler
    on<NumberTriviaEvent>((event, emit) {
      // TODO: ch11 实现
    });
  }
}
