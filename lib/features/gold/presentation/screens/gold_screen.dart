import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/core/constants/app_colors.dart';
import 'package:goldy/core/constants/app_images.dart';
import 'package:goldy/core/constants/app_strings.dart';
import 'package:goldy/core/widgets/custom_text.dart';
import 'package:goldy/features/gold/data/repo/gold_repo.dart';
import 'package:goldy/features/gold/presentation/cubit/gold_cubit.dart';
import 'package:goldy/features/gold/presentation/cubit/gold_states.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GoldCubit(GoldRepo())..getGold(),
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.goldColor),
          centerTitle: true,
          title: CustomText(
            text: AppStrings.goldTitleAppBar,
            fontSize: 24,
            color: AppColors.goldColor,
          ),
        ),
        body: BlocBuilder<GoldCubit, GoldState>(
          builder: (context, state) {
            if (state is GoldLoadingState) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.goldColor),
              );
            } else if (state is GoldErrorState) {
              return Center(
                child: Text(state.error, style: TextStyle(color: Colors.red)),
              );
            } else if (state is GoldSuccessState) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(AppImages.goldImage, height: 250, width: 200),
                    SizedBox(height: 20),
                    CustomText(
                      text:
                          '${state.goldModel.price.toString()} ${AppStrings.currency}',
                      fontSize: 32,
                      color: AppColors.goldColor,
                    ),
                  ],
                ),
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
