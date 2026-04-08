import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:new_app/feature/home/mock/mock.dart';
import 'package:new_app/feature/home/model/category.dart';
import 'package:new_app/feature/home/model/product.dart';
import 'package:new_app/feature/home/provider/category_provider.dart';
import 'package:new_app/feature/home/provider/product_provider.dart';
import 'package:new_app/feature/home/provider/vendor_provider.dart';
import 'package:new_app/utils/constatnts/colors.dart';
import 'package:new_app/utils/theme/container_theme.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendor = ref.watch(vendorProviderProvider);
    final category = ref.watch(categoryProvider);
    final products = ref.watch(productProviderProvider);
    return Scaffold(
      backgroundColor: TColors.background,
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),
                      _buildSearchBar(),
                      SizedBox(height: 16.h),
                      _buildSectionTitle('Categories'),
                      SizedBox(height: 16.h),
                      _buildCategories(category),
                      SizedBox(height: 16.h),
                      _buildSectionTitle('Products'),
                      SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
              _buildAllProductsGrid(products),
            ],
          ),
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

  Widget _buildCategories(AsyncValue<List<CategoryModel>> category) {
    return SizedBox(
      height: 120.h,
      child: category.when(
        data: (categories) => ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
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
                      height: 80.h,
                      width: 80.w,
                      padding: EdgeInsets.all(8.r),
                      decoration: TContainerTheme.lightContainer.copyWith(
                        borderRadius: BorderRadius.circular(50.r),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8.r),
                        child: category.image != null
                            ? Image.network(
                                category.image!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Icon(
                                    _getIconForCategory(category.icon),
                                    size: 30.sp,
                                    color: TColors.primary,
                                  );
                                },
                              )
                            : Icon(
                                _getIconForCategory(category.icon),
                                size: 30.sp,
                                color: TColors.primary,
                              ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    SizedBox(
                      width: 90.w,
                      child: Text(
                        category.name_en,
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
        error: (error, stack) => Center(child: Text('Error: $error')),
        loading: () => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}

IconData _getIconForCategory(String? iconName) {
  switch (iconName) {
    case 'heroicon-o-pizza':
      return Icons.local_pizza;
    case 'heroicon-o-shopping-bag':
      return Icons.shopping_bag;
    case 'heroicon-o-beaker':
      return Icons.science;
    case 'heroicon-o-truck':
      return Icons.local_shipping;
    default:
      return Icons.category;
  }
}

Widget _buildAllProductsGrid(AsyncValue<List<Product>> products) {
  return products.when(
    data: (productList) => SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.h,
          childAspectRatio: 1,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final product = productList.isNotEmpty
              ? productList[index % productList.length]
              : null;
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
                      child: Container(
                        color: Colors.grey[200],
                        child: Icon(
                          Icons.shopping_bag,
                          size: 30.sp,
                          color: TColors.primary,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.all(8.r),
                      child: Text(
                        product?.name ?? 'No product',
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
        }, childCount: productList.isNotEmpty ? productList.length : 12),
      ),
    ),
    error: (error, stack) =>
        SliverToBoxAdapter(child: Center(child: Text('Error: $error'))),
    loading: () =>
        SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
  );
}
