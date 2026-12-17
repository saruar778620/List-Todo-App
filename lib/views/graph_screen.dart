import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/graph_controller.dart';
import '../controllers/home_controller.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/completed_task_chart.dart';
import '../widgets/graph_stat_card.dart';
import '../widgets/home_bottom_bar.dart';

class GraphScreen extends StatefulWidget {
  const GraphScreen({
    required this.homeController,
    required this.onAddTask,
    required this.onHome,
    required this.onCalendar,
    required this.onCategory,
    required this.onSettings,
    super.key,
  });

  final HomeController homeController;
  final VoidCallback onAddTask;
  final VoidCallback onHome;
  final VoidCallback onCalendar;
  final VoidCallback onCategory;
  final VoidCallback onSettings;

  @override
  State<GraphScreen> createState() => _GraphScreenState();
}

class _GraphScreenState extends State<GraphScreen> {
  late final GraphController _graphController;

  @override
  void initState() {
    super.initState();
    _graphController = GraphController(widget.homeController);
  }

  @override
  void dispose() {
    _graphController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: const SystemUiOverlayStyle(
      statusBarColor: AppColors.appBar,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.navigation,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
    child: Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: AnimatedBuilder(
                animation: _graphController,
                builder: (context, _) => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  child: Column(
                    children: [
                      _buildChartCard(),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: GraphStatCard(
                              count: _graphController.completedTaskCount,
                              label: 'Completed Tasks',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: GraphStatCard(
                              count: _graphController.pendingTaskCount,
                              label: 'Pending Task',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HomeBottomBar(
        onAddTask: widget.onAddTask,
        graphActive: true,
        onHome: widget.onHome,
        onCalendar: widget.onCalendar,
        onCategory: widget.onCategory,
      ),
    ),
  );

  Widget _buildHeader(BuildContext context) => Container(
    height: 56,
    color: AppColors.appBar,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
      children: [
        const Expanded(child: Text('Category', style: AppTextStyles.brand)),
        SizedBox(
          width: 40,
          height: 40,
          child: Material(
            color: Colors.transparent,
            shape: const CircleBorder(
              side: BorderSide(color: AppColors.outline),
            ),
            child: InkWell(
              key: const ValueKey('graph-settings'),
              customBorder: const CircleBorder(),
              onTap: widget.onSettings,
              child: Center(
                child: SvgPicture.asset(
                  'assets/icons/settings.svg',
                  width: 24,
                  height: 24,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _buildChartCard() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Completed task',
                  style: AppTextStyles.control.copyWith(fontSize: 16),
                ),
              ),
            ),
            _buildPeriodSelector(),
          ],
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: CompletedTaskChart(
            buckets: _graphController.buckets,
            selectedIndex: _graphController.selectedIndex,
            axisMaximum: _graphController.axisMaximum,
            onBucketSelected: _graphController.selectBucket,
          ),
        ),
      ],
    ),
  );

  Widget _buildPeriodSelector() => PopupMenuButton<GraphPeriod>(
    key: const ValueKey('graph-period-selector'),
    initialValue: _graphController.period,
    onSelected: _graphController.selectPeriod,
    color: AppColors.navigation,
    elevation: 8,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    itemBuilder: (context) => [
      for (final period in GraphPeriod.values)
        PopupMenuItem(value: period, child: Text(period.label)),
    ],
    child: Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF181818),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _graphController.period.label,
            style: AppTextStyles.control.copyWith(fontSize: 14),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.keyboard_arrow_down, color: AppColors.white),
        ],
      ),
    ),
  );
}
