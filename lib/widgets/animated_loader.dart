import 'dart:math' as math;
import 'package:flutter_svg/svg.dart';
import 'package:services_app/utils/resources.dart';

class AnimatedLoader extends StatefulWidget {
  const AnimatedLoader({super.key, required this.text});
  final String text;

  @override
  State<AnimatedLoader> createState() => _AnimatedLoaderState();
}

class _AnimatedLoaderState extends State<AnimatedLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = AppConstants().getRatio(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: controller,
          builder: (_, child) {
            return Transform.rotate(
              angle: controller.value * 2 * math.pi,
              child: child,
            );
          },
          child: SvgPicture.asset('assets/icons/loading.svg'),
        ),
        Text(
          widget.text,
          textAlign: TextAlign.center,
          style: Fonts().s16w600(ratio).copyWith(
                color: AppColors.activeColor,
              ),
        ),
      ],
    );
  }
}
