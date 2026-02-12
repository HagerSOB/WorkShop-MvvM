import 'package:work_shop1/features/gold/data/models/gold-modle.dart';

abstract class GoldState {}

class InitialGoldState extends GoldState {}

class LoadingGoldState extends GoldState {}

class SuccesesGoldState extends GoldState {
  final GoldModel goldModle;

  SuccesesGoldState({required this.goldModle});
}

class ErrorGoldState extends GoldState {
  final String ErrMsg;

  ErrorGoldState({required this.ErrMsg});
}
