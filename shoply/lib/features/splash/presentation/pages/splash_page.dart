import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shoply/features/home/presentation/pages/product_page_warpper.dart';
import 'package:shoply/features/welcome/welcome_page.dart';
import 'package:shoply/widgets/custom_text.dart';
import '../../../../core/data/datasources/storage_local_data_source.dart';
import '../../../onboarding/presentation/pages/onboarding_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late Animation<double> imgAnimation;
  late AnimationController imgAnimationController;
  late Animation<double> txtAnimation;
  late AnimationController txtAnimationController;

  double imgScale = 0.0;
  double txtScale = 0.0;

  @override
  void initState() {
    super.initState();

    const durationImg = Duration(milliseconds: 1000);
    const durationTxt = Duration(milliseconds: 1000);

    imgAnimationController = AnimationController(duration: durationImg, vsync: this);
    imgAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: imgAnimationController, curve: Curves.fastLinearToSlowEaseIn),
    )..addListener(() => setState(() => imgScale = imgAnimation.value));

    txtAnimationController = AnimationController(duration: durationTxt, vsync: this);
    txtAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: txtAnimationController, curve: Curves.fastLinearToSlowEaseIn),
    )..addListener(() => setState(() => txtScale = txtAnimation.value));

    _startImgAnimation();
  }

  void _startImgAnimation() {
    imgAnimationController.forward().then((_) => _startTxtAnimation());
  }

  void _startTxtAnimation() {
    txtAnimationController.forward().then((_) => _navigateToNextScreen());
  }

  void _navigateToNextScreen() {
    final storage = StorageLocalDataSource.instance;
    if(storage.userSignedIn()){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ProductsPageWrapper()),
      );
    } else if (storage.onboardingCompleted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    }
  }

  @override
  void dispose() {
    imgAnimationController.dispose();
    txtAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          height: 844.h,
          width: 390.w,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Transform.scale(
                  scale: imgScale,
                  child: SizedBox(
                    height: 200.h,
                    width: 200.w,
                    child: Image.asset(
                      "assets/images/Add to Cart-amico.png",
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                ),
                SizedBox(height: 60.h),
                Transform.scale(
                  scale: txtScale,
                  child: const CustomText(
                    'Shoply',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
                  ),
                ),
                Transform.scale(
                  scale: txtScale,
                  child: const CustomText(
                    'تجربه جديده فى عالم التسوق',
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
