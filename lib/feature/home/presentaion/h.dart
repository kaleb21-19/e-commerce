import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/feature/home/mock/mock.dart';
import 'package:new_app/utils/constatnts/colors.dart';
import 'package:new_app/utils/theme/container_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: TColors.background,
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildSearchBar(),
                  SizedBox(height: 24.h),
                  _buildSectionTitle('Featured Products', showSeeAll: true),
                  SizedBox(height: 12.h),
                  _buildFeaturedProducts(),
                  SizedBox(height: 12.h),
                  _buildSectionTitle('Categories', showSeeAll: true),
                  SizedBox(height: 12.h),
                  _buildCategories(),
                  SizedBox(height: 32.h),
                  _buildSectionTitle('All Products', showSeeAll: true),
                  SizedBox(height: 12.h),
                ]),
              ),
            ),
            _buildAllProductsGrid(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: TColors.background,
      elevation: 0,
      titleSpacing: 0,
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    TColors.primary,
                    TColors.primary.withValues(alpha: 0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: TColors.primary.withOpacity(0.3),
                    blurRadius: 8.r,
                    offset: Offset(0, 2.h),
                  ),
                ],
              ),
              child: Icon(Icons.person, color: Colors.white, size: 20.sp),
            ),
            SizedBox(width: 12.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: TColors.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  'Kaleb',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: TColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                color: TColors.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8.r,
                    offset: Offset(0, 2.h),
                  ),
                ],
              ),
              child: IconButton(
                iconSize: 22.sp,
                onPressed: () {
                  // TODO: Open notifications
                },
                icon: Icon(
                  Icons.notifications_outlined,
                  color: TColors.textPrimary,
                ),
              ),
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 50.h,
      decoration: BoxDecoration(
        color: TColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search food, groceries, pharmacy...',
          hintStyle: TextStyle(color: TColors.textSecondary, fontSize: 14.sp),
          prefixIcon: Icon(Icons.search, color: TColors.primary, size: 22.sp),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 16.h),
        ),
        onChanged: (value) {
          // TODO: real search logic later
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title, {bool showSeeAll = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: TColors.textPrimary,
          ),
        ),
        if (showSeeAll)
          TextButton(
            onPressed: () {
              // TODO: Navigate to full list
            },
            child: Text(
              'See all',
              style: TextStyle(
                fontSize: 14.sp,
                color: TColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 120.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: Mock.categories.length,
        itemBuilder: (context, index) {
          final category = Mock.categories[index];
          return Padding(
            padding: EdgeInsets.only(left: index == 0 ? 0 : 16.w),
            child: GestureDetector(
              onTap: () {
                // TODO: Navigate to category products
              },

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 70.w,
                    padding: EdgeInsets.all(8.r),
                    decoration: TContainerTheme.lightContainer.copyWith(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: Image.asset(
                        category['image'] ?? 'assets/placeholder.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  SizedBox(
                    width: 70.w,
                    child: Text(
                      category['name'] ?? '',
                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: TColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedProducts() {
    return SizedBox(
      height: 140.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: Mock.products.length,
        itemBuilder: (context, index) {
          final product = Mock.products[index];
          return Padding(
            padding: EdgeInsets.only(left: index == 0 ? 0 : 16.w),
            child: GestureDetector(
              onTap: () {
                // TODO: Go to product detail
              },
              child: Container(
                width: 120.w,
                padding: EdgeInsets.all(8.r),
                decoration: TContainerTheme.lightContainer.copyWith(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: Image.asset(
                          product['image'] ?? 'assets/placeholder.png',
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      product['name'] ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: TColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAllProductsGrid() {
    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 1, // adjusted for better look
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final product =
                Mock.products[index % Mock.products.length]; // loop mock data
            return GestureDetector(
              onTap: () {
                // TODO: Go to product detail
              },
              child: Container(
                decoration: TContainerTheme.lightContainer.copyWith(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 4,
                      child: ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(12.r),
                        ),
                        child: Image.asset(
                          product['image'] ?? 'assets/placeholder.png',
                          fit: BoxFit.contain,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: EdgeInsets.all(8.r),
                        child: Text(
                          product['name'] ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                            color: TColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          childCount: 12, // show more for demo
        ),
      ),
    );
  }
}
