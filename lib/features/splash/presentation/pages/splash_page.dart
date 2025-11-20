import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/app_durations.dart';
import '../../../../core/constant/app_assets.dart';
import '../../../../core/constant/app_strings.dart';
import '../../../../core/constant/app_sizes.dart';
import '../../../../core/router/router_notifier.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  bool _isImageLoaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Précharger l'image pour qu'elle soit prête avant l'affichage
      await precacheImage(AssetImage(AppAssets.splashImage), context);

      // Une fois l'image chargée, l'afficher avec le texte
      if (mounted) {
        setState(() {
          _isImageLoaded = true;
        });
      }

      // Attendre le délai défini dans AppDurations
      await Future.delayed(AppDurations.splashDelay);

      // Marquer le splash comme complet pour déclencher la redirection vers onboarding
      if (mounted) {
        ref.read(routerNotifierProvider).setSplashComplete(true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Center(
        child: _isImageLoaded
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Image du splash (même position que le splash screen natif)
                  Image.asset(
                    AppAssets.splashImage,
                    width: 200,
                    height: 200,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: AppSizes.gapL),
                  // Texte du splash (seul élément qui différencie du splash natif)
                  Text(
                    AppStrings.splashTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.blueText,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              )
            : const SizedBox.shrink(), // Afficher rien tant que l'image n'est pas chargée
      ),
    );
  }
}
