
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shoply/features/welcome/welcome_page.dart';
import '../../../../core/data/datasources/storage_local_data_source.dart';
import '../../../../widgets/custom_text.dart';


class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final storage = StorageLocalDataSource.instance;

    return SafeArea(
      child: IntroductionScreen(
        globalBackgroundColor: Theme.of(context).scaffoldBackgroundColor,
        pages: [
          PageViewModel(
            titleWidget: CustomText(
              'Welcome',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            bodyWidget: CustomText(
              'Discover our products and enjoy shopping!',
              style: TextStyle(fontSize: 16.sp),
            ),
            image: Center(
              child:SvgPicture.asset('assets/svg/Catalogue-cuate.svg', height: 250.h),
            ),
          ),
          PageViewModel(
            titleWidget: CustomText(
              'Fast Delivery',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            bodyWidget: CustomText(
              'We deliver your orders quickly and safely.',
              style: TextStyle(fontSize: 16.sp),
            ),
            image: Center(
              child:SvgPicture.asset('assets/svg/Catalogue-amico.svg', height: 250.h),
            ),
          ),
          PageViewModel(
            titleWidget: CustomText(
              'Get Started',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
            ),
            bodyWidget: CustomText(
              'Sign up or login to start shopping.',
              style: TextStyle(fontSize: 16.sp),
            ),
            image: Center(
              child:SvgPicture.asset('assets/svg/Catalogue-pana.svg', height: 250.h),
            ),
          ),
        ],
        onDone: () async {
          await storage.setOnboardingCompleted();
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const WelcomeScreen()),
          );
        },
        showSkipButton: true,
        skip:  Text('Skip', style: TextStyle(fontWeight: FontWeight.w600,color: Theme.of(context).textTheme.bodyMedium!.color)),
        next:  Icon(Icons.arrow_forward,color: Theme.of(context).textTheme.bodyMedium!.color),
        done:  Text('Done', style: TextStyle(fontWeight: FontWeight.w600,color: Theme.of(context).textTheme.bodyMedium!.color)),
        dotsDecorator: DotsDecorator(
          activeColor: Theme.of(context).primaryColor,
          size: const Size.square(10.0),
          activeSize: const Size(20.0, 10.0),
          activeShape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
        ),
      ),
    );
  }
}

