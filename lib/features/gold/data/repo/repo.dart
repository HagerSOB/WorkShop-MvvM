import 'package:dartz/dartz.dart';
import 'package:work_shop1/core/networking/api-constants.dart';
import 'package:work_shop1/core/networking/dio-helper.dart';
import 'package:work_shop1/features/gold/data/models/gold-modle.dart';

class GoldRepo{
  Future<Either<String ,GoldModel>> getGold() async{
  try{
    final res=await DioHelper.getData(endPoint: ApiConstants.goldEndPoint);
   return right(GoldModel.fromJson(res.data));

  }
  catch(e){
return left(e.toString());
  }

  }
}