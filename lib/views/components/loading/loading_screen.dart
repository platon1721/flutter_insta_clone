import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram_clone/views/constants/app_colors.dart';
import 'package:instagram_clone/views/constants/strings.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class LoadingScreen {
  LoadingScreen._();

  static final LoadingScreen _sharedInstance = LoadingScreen._();

  factory LoadingScreen.instance() => _sharedInstance;

  OverlayEntry? _currentOverlay;

  void show({
    required BuildContext context,
     String text = Strings.loading,
}) {
    if (_currentOverlay != null) {
      return;
    }

    final overlayState = Overlay.of(context);

    _currentOverlay = OverlayEntry(builder: (context) {
      return Material(
        color: Colors.black.withAlpha(128),
        child: Center(
          child: LoadingAnimationWidget.discreteCircle(
              color: AppColors.loginButtonColor,
              size: 150,
              secondRingColor: AppColors.primaryColor,
              thirdRingColor: AppColors.secondaryColor
          ),
        )
      );
    });

    // _currentOverlay = OverlayEntry(
    //   builder: (context) {
    //     return Stack(
    //       children: [
    //         const ModalBarrier(
    //           dismissible: false,
    //           color: Colors.black54,
    //         ),
    //         Center(
    //           child: Column(
    //             mainAxisSize: MainAxisSize.min,
    //             children: [
    //               LoadingAnimationWidget.discreteCircle(
    //                 color: AppColors.loginButtonColor,
    //                 size: 200,
    //                 secondRingColor: AppColors.primaryColor,
    //                 thirdRingColor: AppColors.secondaryColor,
    //               ),
    //               const SizedBox(height: 30),
    //               const Text(
    //                 text,
    //                 style: TextStyle(
    //                   color: Colors.white,
    //                   fontSize: 40,
    //                   fontWeight: FontWeight.w500,
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ),
    //       ],
    //     );
    //   },
    // );


    overlayState.insert(_currentOverlay!);
  }

  void hide() {
    _currentOverlay?.remove();
    _currentOverlay = null;
  }
}