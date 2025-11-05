import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../widgets/custom_text.dart';
import '../auth/presentation/pages/login_page.dart';
import '../auth/presentation/pages/sign_up_page.dart';
import '../home/presentation/pages/product_page_warpper.dart';
import '../home/presentation/pages/products_page.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: 390.w,
        height: 844.h,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/Add to Cart-amico.png',
              height: 250.h,
              width: 250.w,
            ),
            SizedBox(height: 40.h),
            const CustomText(
              'Welcome to Shoply',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20.h),
            const CustomText(
              'Your favorite shopping app',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 60.h),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignInScreen()),
                );
              },
              child: const CustomText('Sign In'),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(300.w, 50.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              ),
            ),
            SizedBox(height: 20.h),
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignUpScreen()),
                );
              },
              child: const CustomText('Sign Up'),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(300.w, 50.h),
                side: const BorderSide(color: Colors.indigo),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              ),
            ),
            SizedBox(height: 20.h),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ProductsPageWrapper()),
                );
              },
              child: const CustomText('Skip'),
            ),
          ],
        ),
      ),
    );
  }
}
