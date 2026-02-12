import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_shop1/core/constants/app_images.dart';
import 'package:work_shop1/features/gold/data/repo/repo.dart';
import 'package:work_shop1/features/gold/presentation/cubit/gold-cubit.dart';
import 'package:work_shop1/features/gold/presentation/cubit/gold-state.dart';
import 'package:work_shop1/features/gold/presentation/views/widget/costom-text.dart';

class GoldView extends StatelessWidget {
  const GoldView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) { 
        return GoldCubit(GoldRepo())..getGold();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          centerTitle: true,
          title:CustomGoldText(text: "Gold"),

        ),
        body: BlocBuilder<GoldCubit,GoldState>(
          builder: (context,state){
            if(state is LoadingGoldState){
              return Center(child: CircularProgressIndicator(color: Colors.white,));
            }
            else if(state is ErrorGoldState){
              return Center(child: CustomGoldText(text: 'Something Wrong',));
            }
            else if( state is SuccesesGoldState){
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.gold,
                    width: 200,
                    height: 250,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomGoldText(text:state.goldModle.price.toString()),
                      CustomGoldText(text: " USD"),

                    ],
                  )
                ],
              );

            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
