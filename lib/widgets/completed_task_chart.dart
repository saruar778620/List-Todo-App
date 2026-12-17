import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../controllers/graph_controller.dart';
import '../theme/app_colors.dart';

class CompletedTaskChart extends StatelessWidget {
  const CompletedTaskChart({
    required this.buckets,
    required this.selectedIndex,
    required this.axisMaximum,
    required this.onBucketSelected,
    super.key,
  });

  final List<GraphBucket> buckets;
  final int selectedIndex;
  final int axisMaximum;
  final ValueChanged<int> onBucketSelected;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 195,
    child: Row(
      children: [
        SizedBox(
          width: 20,
          height: 165,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var step = 5; step >= 0; step--)
                Text(
                  (axisMaximum * step ~/ 5).toString().padLeft(2, '0'),
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 10,
                    height: 1,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            children: [
              Expanded(child: _buildBars()),
              SizedBox(
                height: 28,
                child: Row(
                  children: [
                    for (var index = 0; index < buckets.length; index++)
                      Expanded(
                        child: Center(
                          child: Text(
                            buckets[index].label,
                            maxLines: 1,
                            overflow: TextOverflow.clip,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 11,
                              height: 1,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _buildBars() => LayoutBuilder(
    builder: (context, constraints) {
      final plotHeight = constraints.maxHeight;
      final maxBarHeight = math.max(1.0, plotHeight - 24);
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var index = 0; index < buckets.length; index++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onBucketSelected(index),
                child: LayoutBuilder(
                  builder: (context, itemConstraints) {
                    final bucket = buckets[index];
                    final isSelected = index == selectedIndex;
                    final barHeight = bucket.completedTasks == 0
                        ? 2.0
                        : maxBarHeight * bucket.completedTasks / axisMaximum;
                    final barWidth = math.min(
                      28.0,
                      itemConstraints.maxWidth * 0.72,
                    );
                    return Stack(
                      alignment: Alignment.bottomCenter,
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          bottom: 0,
                          child: Container(
                            width: barWidth,
                            height: barHeight,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.violet
                                  : const Color(0xFFF2E9F9),
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ),
                        ),
                        if (isSelected) ...[
                          Positioned(
                            bottom: barHeight - 5,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: AppColors.violet,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: barHeight + 10,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${bucket.completedTasks.toString().padLeft(2, '0')} Task',
                                maxLines: 1,
                                style: const TextStyle(
                                  color: Color(0xFF202020),
                                  fontSize: 11,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ),
            ),
        ],
      );
    },
  );
}
