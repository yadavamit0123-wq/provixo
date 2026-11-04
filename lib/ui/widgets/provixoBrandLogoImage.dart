import 'package:e_demand/app/generalImports.dart';
import 'package:flutter/material.dart';

/// ProVixo brand mark (icon + wordmark) for splash and auth screens.
class ProvixoBrandLogoImage extends StatelessWidget {
  const ProvixoBrandLogoImage.auth({super.key}) : _splash = false;

  const ProvixoBrandLogoImage.splash({super.key}) : _splash = true;

  final bool _splash;

  @override
  Widget build(BuildContext context) {
    if (_splash) {
      return Image.asset(
        AppAssets.provixoBrandLogo,
        width: MediaQuery.sizeOf(context).width * 0.72,
        fit: BoxFit.contain,
      );
    }
    return Image.asset(
      AppAssets.provixoBrandLogo,
      width: 220,
      fit: BoxFit.contain,
    );
  }
}

/// Image loading / empty placeholder using ProVixo branding.
class ProvixoPlaceholderImage extends StatelessWidget {
  const ProvixoPlaceholderImage({
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.avoideResponsive = false,
  });

  final double? width;
  final double? height;
  final BoxFit fit;
  final bool avoideResponsive;

  @override
  Widget build(BuildContext context) {
    final double? w = avoideResponsive ? width : width?.rs(context);
    final double? h = avoideResponsive ? height : height?.rs(context);
    return Image.asset(
      AppAssets.placeHolder,
      width: w,
      height: h,
      fit: fit,
    );
  }
}
