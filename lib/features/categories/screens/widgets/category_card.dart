import 'package:Homely/features/home/data/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../../core/common/animations/button_animation.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_typography.dart';
import '../sub_category_screen.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final bool isGridView;

  const CategoryCard({
    required this.category,
    this.isGridView = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return ButtonAnimation(
      onTap: () {
        Get.to(() => SubCategoryView(category: category));
      },
      child: Column(
        children: [
          Container(
            height: isGridView ? 72.h : 58.h,
            width: isGridView ? 72.h : 58.h,
            padding: EdgeInsets.all(isGridView ? 18.h : 14.h),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  category.color.withOpacity(0.6),
                  category.color,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: SvgPicture.asset(category.image),
          ),
          SizedBox(height: 12.h),
          Text(
            category.name,
            style: AppTypography.kMedium14.copyWith(
              color: isDark ? AppColors.kWhite : AppColors.kGrey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class CategorySeeAllButton extends StatelessWidget {
  final VoidCallback onTap;

  const CategorySeeAllButton({required this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return ButtonAnimation(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 58.h,
            width: 58.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isDark ? AppColors.kContentColor : AppColors.kNeutral03,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: isDark ? AppColors.kWhite : AppColors.kGrey,
              size: 26.sp,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'See All',
            style: AppTypography.kMedium14.copyWith(
              color: isDark ? AppColors.kWhite : AppColors.kGrey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
