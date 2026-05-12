part of 'tips_cubit.dart';

sealed class TipsState extends Equatable {
  const TipsState();

  @override
  List<Object> get props => [];
}

final class TipsInitial extends TipsState {}

final class TipsLoading extends TipsState {}

final class TipsSuccess extends TipsState {
  final List<String> tips;

  const TipsSuccess(this.tips);

  @override
  List<Object> get props => [tips];
}

final class TipsError extends TipsState {
  final String message;

  const TipsError(this.message);

  @override
  List<Object> get props => [message];
}