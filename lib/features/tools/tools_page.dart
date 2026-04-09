import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'tools_controller.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ToolsController());
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFC),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _buildHeaderSection(statusBarHeight, controller),
          ),
          SliverToBoxAdapter(
            child: Obx(() {
              return AnimatedCrossFade(
                firstChild: _buildCategoryFilters(controller),
                secondChild: _buildExpandedFilters(controller),
                crossFadeState: controller.isFilterExpanded.value
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
              );
            }),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            sliver: _buildToolsGrid(),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(
    double statusBarHeight,
    ToolsController controller,
  ) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: statusBarHeight + 20,
        left: 24,
        right: 24,
        bottom: 30,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: [0.0849, 0.50, 0.9151],
          colors: [Color(0xFF0A2A6E), Color(0xFF1952A8), Color(0xFF38B6FF)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '4HospiceRx',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Clinical Tools',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '12 of 12 tools — A-Z',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: controller.toggleFilter,
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Obx(
                    () => Icon(
                      controller.isFilterExpanded.value
                          ? Icons.close
                          : Icons.tune,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Search Bar
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: Colors.white.withValues(alpha: 0.7),
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    onTap: () {
                      if (!controller.isFilterExpanded.value) {
                        controller.toggleFilter();
                      }
                    },
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Search tools...',
                      hintStyle: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilters(ToolsController controller) {
    return Container(
      height: 60,
      color: const Color(0xFFFAFBFC),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          final category = controller.categories[index];
          return GestureDetector(
            onTap: () => controller.selectCategoryByName(category),
            child: Obx(() {
              final isSelected = controller.selectedCategory.value == category;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 0,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF1DBDF3)
                      : const Color(0xFFEEF2F6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF7E8CA0),
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }

  Widget _buildExpandedFilters(ToolsController controller) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFilterSectionTitle('SORT BY'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildFilterPill(
                  controller,
                  'A -> Z',
                  Icons.arrow_downward,
                  isSort: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildFilterPill(
                  controller,
                  'Z -> A',
                  Icons.arrow_upward,
                  isSort: true,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildFilterPill(
                  controller,
                  'Category',
                  Icons.grid_view,
                  isSort: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildFilterSectionTitle('BADGE'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildFilterPill(
                controller,
                'All Tools',
                Icons.check,
                isBadge: true,
              ),
              _buildFilterPill(controller, 'Popular', null, isBadge: true),
              _buildFilterPill(controller, 'New', null, isBadge: true),
              _buildFilterPill(controller, 'Alert', null, isBadge: true),
              _buildFilterPill(controller, 'No Badge', null, isBadge: true),
            ],
          ),
          const SizedBox(height: 24),
          _buildFilterSectionTitle('CATEGORY'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: controller.categories
                .map(
                  (cat) =>
                      _buildFilterPill(controller, cat, null, isCategory: true),
                )
                .toList(),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: controller.resetFilters,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.refresh, size: 16, color: Color(0xFF7E8CA0)),
                      SizedBox(width: 8),
                      Text(
                        'Reset All',
                        style: TextStyle(
                          color: Color(0xFF7E8CA0),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: controller.toggleFilter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1DBDF3),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check, size: 16, color: Colors.white),
                      SizedBox(width: 8),
                      Text(
                        'Show 12 Tools',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Color(0xFF8697A8),
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _buildFilterPill(
    ToolsController controller,
    String label,
    IconData? icon, {
    bool isSort = false,
    bool isBadge = false,
    bool isCategory = false,
  }) {
    return Obx(() {
      bool isSelected = false;
      if (isSort)
        isSelected = controller.selectedSort.value == label;
      else if (isBadge)
        isSelected = controller.selectedBadge.value == label;
      else if (isCategory)
        isSelected = controller.selectedCategory.value == label;

      return GestureDetector(
        onTap: () {
          if (isSort)
            controller.selectSort(label);
          else if (isBadge)
            controller.selectBadge(label);
          else if (isCategory)
            controller.selectCategoryByName(label);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF1DBDF3)
                : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16,
                  color: isSelected ? Colors.white : const Color(0xFF7E8CA0),
                ),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF7E8CA0),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildToolsGrid() {
    final toolsList = [
      {
        'color': const Color(0xFF38B6FF),
        'icon': Icons.calculate_outlined,
        'isPopular': true,
        'title': 'Methadone Calculator',
        'subtitle': 'Methadone conversion for hospice patients',
      },
      {
        'color': const Color(0xFFFA4D69),
        'icon': Icons.medical_services_outlined,
        'title': 'Nausea Management',
        'subtitle': 'Antiemetic selection and escalation pathways',
      },
      {
        'color': const Color(0xFF00CFA1),
        'icon': Icons.bar_chart_rounded,
        'isPopular': true,
        'title': 'Palliative Performance Scale (PPS)',
        'subtitle': 'Functional status and prognosis assessment',
      },
      {
        'color': const Color(0xFF1DBDF3),
        'icon': Icons.air_rounded,
        'title': 'Respiratory Therapy Interchange',
        'subtitle': 'Inhaler & nebulizer therapeutic substitutions',
      },
      {
        'color': const Color(0xFFF97316),
        'icon': Icons.water_drop_outlined,
        'title': 'Secretion Management',
        'subtitle': 'Death rattle and secretion control protocols',
      },
      {
        'color': const Color(0xFF10B981),
        'icon': Icons.bolt_rounded,
        'title': 'Seizure Management',
        'subtitle': 'Seizure prophylaxis and acute management',
      },
      {
        'color': const Color(0xFFFA4D69),
        'icon': Icons.shield_outlined,
        'title': 'Antibiotic Appropriateness',
        'subtitle': 'Evaluate antibiotic necessity in hospice patients',
      },
      {
        'color': const Color(0xFFB155FF),
        'icon': Icons.healing,
        'title': 'Buprenorphine Decision',
        'subtitle': 'Buprenorphine initiation & dosing guidance',
      },
      {
        'color': const Color(0xFFFF8A00),
        'icon': Icons.block,
        'title': 'Crushability / Do Not Crush',
        'subtitle': 'Identify medications safe to crush or split',
      },
      {
        'color': const Color(0xFF5D7AFF),
        'icon': Icons.psychology_outlined,
        'title': 'Delirium Management',
        'subtitle': 'Assess and manage terminal delirium episodes',
      },
      {
        'color': const Color(0xFFEF5350),
        'icon': Icons.water_drop_outlined,
        'title': 'Hospice Anticoagulation',
        'subtitle': 'Anticoagulation risk-benefit in hospice context',
      },
      {
        'color': const Color(0xFF00B894),
        'icon': Icons.vaccines_outlined,
        'title': 'Ketamine Consideration',
        'subtitle': 'Low-dose ketamine assessment for refractory pain',
      },
    ];

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.70,
      ),
      delegate: SliverChildBuilderDelegate((context, index) {
        final tool = toolsList[index];
        return _buildToolGridCard(
          iconColor: tool['color'] as Color,
          icon: tool['icon'] as IconData,
          isPopular: tool['isPopular'] as bool? ?? false,
          title: tool['title'] as String,
          subtitle: tool['subtitle'] as String,
        );
      }, childCount: toolsList.length),
    );
  }

  Widget _buildToolGridCard({
    required Color iconColor,
    required IconData icon,
    bool isPopular = false,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: iconColor,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: iconColor.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 12),
          if (isPopular) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF38B6FF).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome, color: Color(0xFF38B6FF), size: 10),
                  SizedBox(width: 4),
                  Text(
                    'Popular',
                    style: TextStyle(
                      color: Color(0xFF38B6FF),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF032250),
              fontSize: 15,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF8697A8),
              fontSize: 11,
              height: 1.3,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F5F9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: iconColor.withValues(alpha: 0.8),
                  size: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
