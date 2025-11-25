import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/ipo_entity.dart';
import '../../domain/usecases/get_ipos_usecase.dart';

part 'ipo_event.dart';
part 'ipo_state.dart';

@injectable
class IpoBloc extends Bloc<IpoEvent, IpoState> {
  final GetIposUseCase getIpos;

  IpoBloc(this.getIpos) : super(IpoInitial()) {
    on<LoadIposEvent>(_onLoadIpos);
  }

  Future<void> _onLoadIpos(
    LoadIposEvent event,
    Emitter<IpoState> emit,
  ) async {
    emit(IpoLoading());
    final result = await getIpos();
    result.fold(
      (failure) => emit(IpoError(failure.message)),
      (ipos) => emit(IpoLoaded(ipos)),
    );
  }
}
