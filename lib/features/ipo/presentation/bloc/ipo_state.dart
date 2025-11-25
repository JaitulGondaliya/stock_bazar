part of 'ipo_bloc.dart';

abstract class IpoState extends Equatable {
  const IpoState();

  @override
  List<Object> get props => [];
}

class IpoInitial extends IpoState {}

class IpoLoading extends IpoState {}

class IpoLoaded extends IpoState {
  final List<IpoEntity> ipos;

  const IpoLoaded(this.ipos);

  @override
  List<Object> get props => [ipos];
}

class IpoError extends IpoState {
  final String message;

  const IpoError(this.message);

  @override
  List<Object> get props => [message];
}
