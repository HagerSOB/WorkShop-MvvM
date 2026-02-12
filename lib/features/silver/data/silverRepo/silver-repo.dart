import 'package:dartz/dartz.dart';
import 'package:work_shop1/core/networking/api-constants.dart';
import 'package:work_shop1/core/networking/dio-helper.dart';
import 'package:work_shop1/features/silver/data/models/silver-modle.dart';

class SilverRepo{
  Future<Either<String ,SilverModel>> getSilver() async{
    try{
      final res=await DioHelper.getData(endPoint: ApiConstants.sliverEndPoint);
      return right(SilverModel.fromJson(res.data));

    }
    catch(e){
      return left(e.toString());
    }

  }
}