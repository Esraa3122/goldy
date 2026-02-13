import 'package:goldy/features/sliver/data/model/sliver_model.dart';

abstract class SliverState {}

class SliverInitialState extends SliverState {}

class SliverErrorState extends SliverState {
  final String error;

  SliverErrorState({required this.error});
}

class SliverSuccessState extends SliverState {
  final SliverModel sliverModel;

  SliverSuccessState({required this.sliverModel});
}

class SliverLoadingState extends SliverState {}

