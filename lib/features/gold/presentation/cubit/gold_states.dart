import 'package:goldy/features/gold/data/models/gold_model.dart';

abstract class GoldState {}

class GoldInitialState extends GoldState {}

class GoldErrorState extends GoldState {
  final String error;

  GoldErrorState({required this.error});
}

class GoldSuccessState extends GoldState {
  final GoldModel goldModel;

  GoldSuccessState({required this.goldModel});
}

class GoldLoadingState extends GoldState {}

