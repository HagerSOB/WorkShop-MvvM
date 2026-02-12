import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_shop1/features/silver/data/silverRepo/silver-repo.dart';
import 'package:work_shop1/features/silver/presentation/cubit/silver-state.dart';

class SilverCubit extends Cubit<SilverState>{
  final SilverRepo silverRepo;
  SilverCubit(this.silverRepo):super(InitialSilverState());
  Future<void> GetSilver() async{
    emit(LoadingSilverState());
    final res=await silverRepo.getSilver();
    res.fold((error){
      emit(ErrorSilverState(ErrMsg: error));

    }, (silverModel){
      emit(SuccesesSilverState (silverModel: silverModel));
    });
  }

}
