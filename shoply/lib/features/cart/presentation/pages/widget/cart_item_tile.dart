import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../../auth/presentation/cubit/auth_state.dart';
import '../../../data/models/cart_item.dart';
import '../../cubit/cart_cubit.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;

  const CartItemTile({super.key, required this.item});

  void _requireAuth(BuildContext context, VoidCallback action) {
    final authState = context.read<AuthCubit>().state;
    if (authState is! AuthAuthenticated) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Login Required"),
          content: const Text("You must be logged in to edit your cart."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/login');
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
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                item.thumbnail,
                width: 70.w,
                height: 70.h,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '\$${item.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                      fontSize: 13.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Column(
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.remove_circle_outline, size: 22.sp),
                      onPressed: () {
                        _requireAuth(context, () {
                          final newQty = (item.quantity - 1).clamp(1, 999);
                          context
                              .read<CartCubit>()
                              .updateQuantity(item.productId, newQty);
                        });
                      },
                    ),
                    Text(
                      '${item.quantity}',
                      style: TextStyle(
                          fontSize: 14.sp, fontWeight: FontWeight.w500),
                    ),
                    IconButton(
                      icon: Icon(Icons.add_circle_outline, size: 22.sp),
                      onPressed: () {
                        _requireAuth(context, () {
                          context
                              .read<CartCubit>()
                              .updateQuantity(item.productId, item.quantity + 1);
                        });
                      },
                    ),
                  ],
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline,
                      color: Colors.red, size: 20.sp),
                  tooltip: 'Remove',
                  onPressed: () {
                    _requireAuth(
                      context,
                          () => context
                          .read<CartCubit>()
                          .removeFromCart(item.productId),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
