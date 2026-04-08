import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_app/feature/home/provider/category_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileProvider = ref.watch(categoryProvider);
    return profileProvider.when(
      data: (data) {
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final vendor = data[index];
            return Text(vendor.name_en);
          },
        );
      },
      loading: () {
        return Container();
      },
      error: (error, stackTrace) {
        return Container();
      },
    );
  }
}
