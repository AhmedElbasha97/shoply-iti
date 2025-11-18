import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../widgets/bottom_nav_bar.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import 'widget/cart_item_tile.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  void _requireAuth(BuildContext context, VoidCallback action) {
    final authState = context.read<AuthCubit>().state;
    if (authState is! AuthAuthenticated) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Login Required"),
          content: const Text("You must be logged in to modify your cart."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
              child: const Text("Login"),
            ),
          ],
        ),
      );
      return;
    }
    action();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: const BottomNavBar(currentIndex: 0),
        appBar: AppBar(
          title: Text(
            'Your Cart',
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartInitial || state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return const Center(child: Text('Cart is empty'));
              }
              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
                      itemCount: state.items.length,
                      itemBuilder: (_, i) => CartItemTile(item: state.items[i]),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(16.r)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          offset: const Offset(0, -2),
                          blurRadius: 6.r,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total:',
                              style: TextStyle(
                                  fontSize: 16.sp, fontWeight: FontWeight.w600),
                            ),
                            Text(
                              '\$${state.total.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.teal,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () => _requireAuth(
                                  context,
                                      () => context.read<CartCubit>().clearCart(),
                                ),
                                icon: Icon(Icons.payment, size: 18.sp),
                                label: Text('Checkout',
                                    style: TextStyle(fontSize: 14.sp)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                  padding:
                                  EdgeInsets.symmetric(vertical: 12.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => _requireAuth(
                                  context,
                                      () => context.read<CartCubit>().clearCart(),
                                ),
                                icon: Icon(Icons.delete_forever, size: 18.sp),
                                label: Text('Clear Cart',
                                    style: TextStyle(fontSize: 14.sp)),
                                style: OutlinedButton.styleFrom(
                                  padding:
                                  EdgeInsets.symmetric(vertical: 12.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14.h),
                      ],
                    ),
                  ),
                ],
              );
            } else if (state is CartError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
