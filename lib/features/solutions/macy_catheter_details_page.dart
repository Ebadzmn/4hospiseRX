import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MacyCatheterDetailsPage extends StatelessWidget {
  const MacyCatheterDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: const Color(0xFF38B6FF),
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF5D7599), Color(0xFF26477A)],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    right: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFA55EFA).withOpacity(0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.bolt, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text(
                            'Macy Catheter',
                            style: TextStyle(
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
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Macy Catheter Insights',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Clinical evidence, dosing protocols, medication compatibility, and best practices for reliable rectal medication delivery in hospice care',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildStatsGrid(),
                  const SizedBox(height: 20),
                  _buildInfoCard(
                    title: 'What Is the Macy Catheter?',
                    content:
                        'A specially designed rectal catheter that allows comfortable, reliable delivery of liquid medications when oral, sublingual, or IV routes are unavailable or impractical.',
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    title: 'Rapid Onset',
                    content:
                        'Medications administered via the Macy Catheter typically achieve onset within 10-20 minutes, comparable to subcutaneous administration for most hospice medications.',
                  ),
                  const SizedBox(height: 16),
                  _buildInfoCard(
                    title: 'Patient Comfort',
                    content:
                        'Designed for comfort and dignity. Once placed, the catheter remains in position, eliminating the need for repeated rectal access for each medication dose.',
                  ),
                  const SizedBox(height: 24),
                  _buildExpandedCategory(),
                  const SizedBox(height: 16),
                  _buildCollapsedCategory(
                    'Anxiety & Agitation',
                    '3 medications',
                  ),
                  const SizedBox(height: 16),
                  _buildCollapsedCategory(
                    'Nausea & Secretions',
                    '3 medications',
                  ),
                  const SizedBox(height: 16),
                  _buildCollapsedCategory(
                    'Seizure Management',
                    '3 medications',
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 2.5,
        children: [
          _buildStatItem(
            icon: Icons.hexagon_outlined,
            color: const Color(0xFFA55EFA),
            value: '47+',
            label: 'Compatible Drugs',
          ),
          _buildStatItem(
            icon: Icons.star_outline,
            color: const Color(0xFF1DBDF3),
            value: '12',
            label: 'Clinical Protocols',
          ),
          _buildStatItem(
            icon: Icons.check_circle_outline,
            color: const Color(0xFF00B686),
            value: 'Yes',
            label: 'FDA Cleared',
          ),
          _buildStatItem(
            icon: Icons.bolt_outlined,
            color: const Color(0xFFF5A623),
            value: '15-30 min',
            label: 'Avg Onset',
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required Color color,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 16),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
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

  Widget _buildInfoCard({required String title, required String content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF0A2A6E),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              color: Color(0xFF8697A8),
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandedCategory() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFA55EFA).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.local_fire_department_outlined,
                  color: Color(0xFFA55EFA),
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pain Management',
                    style: TextStyle(
                      color: Color(0xFF0A2A6E),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '3 medications',
                    style: TextStyle(
                      color: const Color(0xFF8697A8).withOpacity(0.9),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFCF9FF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFA55EFA).withOpacity(0.08),
              ),
            ),
            child: Column(
              children: [
                _buildMedicationCard(
                  'Morphine Sulfate (liquid)',
                  '5–20 mg q2–4h PRN',
                  'Most commonly used. Well-absorbed rectally.',
                ),
                const SizedBox(height: 12),
                _buildMedicationCard(
                  'Morphine Sulfate (liquid)',
                  '0.5–4 mg q3–4h PRN',
                  'Most commonly used. Well-absorbed rectally.',
                ),
                const SizedBox(height: 12),
                _buildMedicationCard(
                  'Morphine Sulfate (liquid)',
                  '2.5–10 mg q8–12h',
                  'Most commonly used. Well-absorbed rectally.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationCard(String title, String dose, String note) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF6EEFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFA55EFA).withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF0A2A6E),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text(
                'Dose: ',
                style: TextStyle(
                  color: Color(0xFFA55EFA),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                dose,
                style: const TextStyle(color: Color(0xFF8697A8), fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            note,
            style: const TextStyle(
              color: Color(0xFF8697A8),
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollapsedCategory(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFA55EFA).withOpacity(0.15)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF0A2A6E),
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: const Color(0xFF8697A8).withOpacity(0.9),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const Icon(Icons.keyboard_arrow_down, color: Color(0xFFA55EFA)),
        ],
      ),
    );
  }
}
