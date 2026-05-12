import 'package:acne_detection/feature/home/data/repos/tips_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'tips_state.dart';

class TipsCubit extends Cubit<TipsState> {
  final TipsRepository repository;

  TipsCubit({required this.repository}) : super(TipsInitial());

  Future<void> fetchTips({
    required String label,
    required String skinType,
  }) async {
    emit(TipsLoading());

    final result = await repository.getTips(label: label, skinType: skinType);

    result.fold(
      (failure) => emit(TipsError(failure.message)),
      (tips) => emit(TipsSuccess(tips)),
    );
  }
}