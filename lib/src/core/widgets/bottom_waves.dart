import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/res/assets.gen.dart';

import '../../config/res/app_sizes.dart';

class BottomWaves extends StatelessWidget {
  const BottomWaves({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppAssets.svg.wasves3.svg(),
        AppAssets.images.waves2.image(),
      ],
    );
  }
}

class SecBottomWaves extends StatelessWidget {
  const SecBottomWaves({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppAssets.svg.waves5.svg(),
        AppAssets.svg.waves6.svg(),
      ],
    );
  }
}
