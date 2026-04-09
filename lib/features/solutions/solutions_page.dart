import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'solutions_controller.dart';
import 'macy_catheter_details_page.dart';

class SolutionsPage extends StatelessWidget {
  const SolutionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SolutionsController());
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFC),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderSection(statusBarHeight),
            _buildHorizontalFilter(controller),
            Obx(() {
              switch (controller.selectedCategory.value) {
                case 'PBM Pharmacy':
                  return _buildPbmContent();
                case 'Macy Catheter':
                  return _buildMacyContent(context);
                case 'DME Solutions':
                  return _buildDmeContent();
                default:
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Text(
                        'Content for ${controller.selectedCategory.value} coming soon.',
                        style: const TextStyle(color: Color(0xFF8697A8)),
                      ),
                    ),
                  );
              }
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildPbmContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          _buildFeatureCard(
            badgeText: 'PBM Pharmacy',
            badgeColor: const Color(0xFF1DBDF3),
            title: 'Hospice PBM Overview',
            subtitle:
                'Comprehensive pharmacy benefit management designed exclusively for hospice organizations',
            imageIcon: Icons.medication_outlined,
          ),
          const SizedBox(height: 24),
          _buildDetailItem(
            icon: Icons.shield_outlined,
            iconColor: const Color(0xFF1DBDF3),
            title: 'Formulary Management',
            subtitle:
                'Curated hospice-specific formulary with real-time eligibility and coverage verification across all payers.',
          ),
          const SizedBox(height: 24),
          _buildDetailItem(
            icon: Icons.access_time_outlined,
            iconColor: const Color(0xFF1DBDF3),
            title: 'Real-Time Analytics',
            subtitle:
                'Live dashboards tracking medication spend, utilization patterns, and formulary compliance across your agency.',
          ),
          const SizedBox(height: 24),
          _buildDetailItem(
            icon: Icons.description_outlined,
            iconColor: const Color(0xFF1DBDF3),
            title: 'Prior Authorization',
            subtitle:
                'Streamlined PA workflows with dedicated team reducing turnaround to under 24 hours for urgent needs.',
          ),
          const SizedBox(height: 24),
          _buildDetailItem(
            icon: Icons.check_circle_outline,
            iconColor: const Color(0xFF1DBDF3),
            title: 'Regulatory Compliance',
            subtitle:
                'Built-in HIPAA, DEA, and state-specific regulatory compliance monitoring and automated reporting.',
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMacyContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          _buildFeatureCard(
            badgeText: 'Macy Catheter',
            badgeColor: const Color(0xFFA55EFA),
            title: 'Macy Catheter Insights',
            subtitle:
                'Evidence-based clinical guidance for rectal medication administration when oral routes are unavailable.',
            imageIcon: Icons.local_hospital_outlined,
            badgeIcon: Icons.bolt,
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 2.2,
            children: [
              _buildActionTile(Icons.hexagon_outlined, 'Clinical Evidence'),
              _buildActionTile(Icons.star_outline, 'Dosing Protocols'),
              _buildActionTile(
                Icons.check_circle_outline,
                'Medication Compatibility',
              ),
              _buildActionTile(Icons.bolt_outlined, 'Best Practices'),
            ],
          ),
          const SizedBox(height: 24),
          _buildKeyFeaturesCard(),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const MacyCatheterDetailsPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1DBDF3).withValues(alpha: 0.8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Read More',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildKeyFeaturesCard() {
    final features = [
      'Reliable alternative when oral/IV unavailable',
      'Rapid onset within 10-20 minutes',
      'Compatible with most hospice medications',
      'Reduces need for subcutaneous access',
      'Comfortable for patients and families',
      'Evidence-based clinical protocols included',
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Key Features',
            style: TextStyle(
              color: Color(0xFF0A2A6E),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          ...features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFA55EFA).withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFFA55EFA),
                      size: 14,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      feature,
                      style: const TextStyle(
                        color: Color(0xFF8697A8),
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDmeContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        children: [
          _buildFeatureCard(
            badgeText: 'DME Solutions',
            badgeColor: const Color(0xFF00B686),
            title: 'DME Solutions',
            subtitle:
                'Comprehensive durable medical equipment for hospice patient comfort',
            imageIcon: Icons.wheelchair_pickup_outlined,
            badgeIcon: Icons.local_shipping,
          ),
          const SizedBox(height: 24),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.6,
            children: [
              _buildStatCard(
                Icons.inventory_2_outlined,
                '200+',
                'Hospital Beds',
              ),
              _buildStatCard(Icons.group_outlined, '50+', 'Oxygen Equipment'),
              _buildStatCard(
                Icons.access_time_outlined,
                '24h',
                'Mobility Aids',
              ),
              _buildStatCard(Icons.bolt_outlined, '4h', 'Urgent Delivery'),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoCard(
            'The Macy Catheter provides a reliable, comfortable alternative route for rectal medication delivery when oral and IV routes are unavailable. Explore comprehensive clinical evidence, dosing protocols, medication compatibility data, and best practices developed specifically for hospice care settings.',
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00B686),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Explore',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    const tealColor = Color(0xFF00B686);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tealColor.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tealColor.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: tealColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: tealColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: tealColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF8697A8),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String text) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFF00B686).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_outline,
              color: Color(0xFF00B686),
              size: 16,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF8697A8),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFA55EFA).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFA55EFA).withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFA55EFA).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFFA55EFA), size: 16),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF8697A8),
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(double statusBarHeight) {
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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '4HospiceRx',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Solutions',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Pharmacy · Macy Catheter · DME',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHorizontalFilter(SolutionsController controller) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: controller.solutionCategories.length,
        itemBuilder: (context, index) {
          final category = controller.solutionCategories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Obx(() {
              final isSelected = controller.selectedCategory.value == category;
              return ActionChip(
                label: Text(category),
                avatar: Icon(
                  _getCategoryIcon(category),
                  size: 16,
                  color: isSelected ? Colors.white : const Color(0xFF0D253C),
                ),
                onPressed: () => controller.selectCategory(category),
                backgroundColor: isSelected
                    ? const Color(0xFF1DBDF3)
                    : Colors.white,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF0D253C),
                  fontWeight: FontWeight.w600,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: BorderSide(
                    color: isSelected
                        ? Colors.transparent
                        : const Color(0xFF0D253C),
                    width: 1,
                  ),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              );
            }),
          );
        },
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'PBM Pharmacy':
        return Icons.link;
      case 'Macy Catheter':
        return Icons.sync;
      case 'DME Solutions':
        return Icons.local_shipping_outlined;
      case 'Clinical Logistics':
        return Icons.assignment_outlined;
      default:
        return Icons.circle;
    }
  }

  Widget _buildFeatureCard({
    required String badgeText,
    required Color badgeColor,
    required String title,
    required String subtitle,
    required IconData imageIcon,
    IconData badgeIcon = Icons.link,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFE2E8F0), Color(0xFFB5C1CE)],
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      imageIcon,
                      size: 60,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 16,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(badgeIcon, size: 14, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        badgeText,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 16,
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF8697A8),
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF0A2A6E),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF8697A8),
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
