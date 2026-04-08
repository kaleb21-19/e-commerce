import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_app/feature/home/provider/vendor_provider.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vendorProvider = ref.watch(vendorProviderProvider);

    return vendorProvider.when(
      data: (data) {
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final vendor = data[index];
            return Text(vendor.shop_name);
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
