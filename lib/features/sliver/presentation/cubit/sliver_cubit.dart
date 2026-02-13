import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/features/sliver/data/repo/sliver_repo.dart';
import 'package:goldy/features/sliver/presentation/cubit/sliver_state.dart';

class SliverCubit extends Cubit<SliverState> {
  final SliverRepo sliverRepo;
  SliverCubit(this.sliverRepo) : super(SliverInitialState());

  Future<void> getSliver() async {
    emit(SliverLoadingState());
    final res = await sliverRepo.getSliver();
    res.fold(
      (error) {
        emit(SliverErrorState(error: error));
      },
      (sliverModel) {
        emit(SliverSuccessState(sliverModel: sliverModel));
      },
    );
  }
}
