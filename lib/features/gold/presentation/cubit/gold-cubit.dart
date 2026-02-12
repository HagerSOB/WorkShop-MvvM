import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_shop1/features/gold/data/repo/repo.dart';
import 'package:work_shop1/features/gold/presentation/cubit/gold-state.dart';

class GoldCubit extends Cubit<GoldState>{
  final GoldRepo goldRepo;
  GoldCubit(this.goldRepo):super(InitialGoldState());
   Future<void> getGold() async{
     emit(LoadingGoldState());
   final res=await goldRepo.getGold();
   res.fold((error){
     emit(ErrorGoldState(ErrMsg: error));
     
   }, (goldModel){
     emit(SuccesesGoldState(goldModle: goldModel));
   });
}

}
