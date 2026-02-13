import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/core/constants/app_colors.dart';
import 'package:goldy/core/constants/app_images.dart';
import 'package:goldy/core/constants/app_strings.dart';
import 'package:goldy/core/widgets/custom_text.dart';
import 'package:goldy/features/sliver/data/repo/sliver_repo.dart';
import 'package:goldy/features/sliver/presentation/cubit/sliver_cubit.dart';
import 'package:goldy/features/sliver/presentation/cubit/sliver_state.dart';

class SliverScreen extends StatelessWidget {
  const SliverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SliverCubit(SliverRepo())..getSliver(),
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(color: AppColors.sliverColor),
          centerTitle: true,
          title: CustomText(
            text: AppStrings.sliverTitleAppBar,
            fontSize: 24,
            color: AppColors.sliverColor,
          ),
        ),
        body: BlocBuilder<SliverCubit, SliverState>(
          builder: (context, state) {
            if (state is SliverLoadingState) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.sliverColor),
              );
            } else if (state is SliverErrorState) {
              return Center(
                child: Text(state.error, style: TextStyle(color: Colors.red)),
              );
            } else if (state is SliverSuccessState) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(AppImages.sliverImage, height: 250, width: 200),
                    SizedBox(height: 20),
                    CustomText(
                      text: '${state.sliverModel.price.toString()} ${AppStrings.currency}',
                      fontSize: 32,
                      color: AppColors.sliverColor,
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
