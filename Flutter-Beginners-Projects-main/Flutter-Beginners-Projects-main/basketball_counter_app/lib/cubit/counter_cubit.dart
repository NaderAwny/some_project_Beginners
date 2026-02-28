import 'package:basketball_counter_app/cubit/counterstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterinitialState());

  static CounterCubit get(context) => BlocProvider.of(context);
  int teamAcounter = 0;
  int teamBcounter = 0;
  void teamAPlusOnePoint({required int buttonNumber}) {
    teamAcounter += buttonNumber;
    emit(TeamAPlus());
  }

  void teamBPlusOnePoint({required int buttonNumber}) {
    teamBcounter += buttonNumber;
    emit(TeamBPlus());

    // ignore: unused_element
  }

  void resetpoint() {
    teamAcounter = 0;
    teamBcounter = 0;
    emit(Resetpoint());
  }
}
