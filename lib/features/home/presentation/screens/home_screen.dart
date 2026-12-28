import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';
import 'package:raff_app/core/shared/widgets/gradient_bg.dart';
import 'package:raff_app/features/home/presentation/widgets/category_card.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/shared/widgets/app_error_widget.dart';
import '../../../../core/theme/text_style.dart';
import '../cubit/category_cubit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CategoryCubit, CategoryState>(
        builder: (context, state) => state.maybeWhen(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (message) => AppErrorWidget(
            message: message,
            onRetry: () => context.read<CategoryCubit>().fetchCategories(),
          ),
          loaded: (categories) => GradientBG(
            child: CustomScrollView(
              slivers: [
                _buildHeader(context),
                SliverList.builder(
                  itemCount: categories.length,
                  itemBuilder: (ctx, idx) =>
                      CategoryCard(category: categories[idx])
                          .paddingSym(h: 13)
                          .paddingBottom(5),
                ),
              ],
            ),
          ),
          orElse: () => const SizedBox.shrink(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) => SliverToBoxAdapter(
    child: Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(context.l10n.welcome_back, style: AppTextStyles.body14Muted),
              Text('John Doe', style: AppTextStyles.title26ExBold),
            ],
          ),
        ),
        IconButton(
          onPressed: () {
            //! Navigate to profile screen
            context.showSnackBar(
              message: 'Navigate to profile screen',
              isError: false,
            );
          },
          icon: Icon(Icons.person, size: 35.sp),
        ),
      ],
    ).paddingSym(h: 13, v: 5),
  );
}
