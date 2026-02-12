import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:work_shop1/core/constants/app_images.dart';
import 'package:work_shop1/features/gold/presentation/views/widget/costom-text.dart';
import 'package:work_shop1/features/silver/data/silverRepo/silver-repo.dart';
import 'package:work_shop1/features/silver/presentation/cubit/silver-cubit.dart';
import 'package:work_shop1/features/silver/presentation/cubit/silver-state.dart';
import 'package:work_shop1/features/silver/presentation/views/widget/costom-text.dart';

class SlverView extends StatelessWidget {
  const SlverView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) {
        return SilverCubit(SilverRepo())..GetSilver();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          centerTitle: true,
          title:CustomGoldText(text: "Silver"),

        ),
        body: BlocBuilder<SilverCubit,SilverState>(
          builder: (context,state){
            if(state is LoadingSilverState){
              return Center(child: CircularProgressIndicator(color: Colors.white,));
            }
            else if(state is ErrorSilverState){
              return Center(child: CustomSilverText(text: 'Something Wrong',));
            }
            else if( state is SuccesesSilverState){
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.silver,
                    width: 200,
                    height: 250,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomSilverText(text:state.silverModel.price.toString()),
                      CustomSilverText(text: " USD"),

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
