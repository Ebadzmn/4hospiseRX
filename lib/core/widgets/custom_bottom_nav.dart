import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../routes/app_routes.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    // Safely retrieve the current path
    final String currentRoute = GoRouterState.of(context).uri.toString();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.withValues(alpha: 0.1), width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                icon: Icons.home_outlined,
                label: 'Home',
                isActive: currentRoute == AppRoutes.home,
                route: AppRoutes.home,
              ),
              _buildNavItem(
                context,
                icon: Icons.build_outlined,
                label: 'Tools',
                isActive: currentRoute == AppRoutes.tools,
                route: AppRoutes.tools,
              ),
              _buildNavItem(
                context,
                icon: Icons.hexagon_outlined,
                label: 'Pharmacy\nSolutions',
                isActive: currentRoute == AppRoutes.solutions,
                route: AppRoutes.solutions,
              ),
              _buildNavItem(
                context,
                icon: Icons.person_outline,
                label: 'Profile',
                isActive: currentRoute == AppRoutes.profile,
                route: AppRoutes.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isActive,
    String? route,
  }) {
    final activeColor = const Color(0xFF1DBDF3);
    final inactiveColor = const Color(0xFFB5C1CE);

    final currentColor = isActive ? activeColor : inactiveColor;

    return InkWell(
      onTap: () {
        // Prevent navigating to the same active route
        if (route != null && !isActive) {
          GoRouter.of(context).go(route);
        }
      },
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isActive ? 20 : 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? activeColor.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: currentColor, size: 24),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),
              style: TextStyle(
                color: currentColor,
                fontSize: 11,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                height: 1.1,
              ),
              textAlign: TextAlign.center,
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
