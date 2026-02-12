import 'package:work_shop1/features/silver/data/models/silver-modle.dart';

abstract class SilverState {}

class InitialSilverState extends SilverState {}

class LoadingSilverState extends SilverState {}

class SuccesesSilverState extends SilverState {
  final SilverModel silverModel;

  SuccesesSilverState({required this.silverModel});
}

class ErrorSilverState extends SilverState {
  final String ErrMsg;

  ErrorSilverState({required this.ErrMsg});
}
