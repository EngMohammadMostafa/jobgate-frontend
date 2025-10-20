import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/widgets/notification_badge.dart';
import '../features/jobs/presentation/pages/jobs_list_page.dart';
import '../features/courses/presentation/pages/courses_list_page.dart';
// import '../features/consultations/presentation/pages/consultants_list_page.dart';
import '../features/consultations/presentation/pages/consultations_coming_soon_page.dart';
import '../features/consultations/presentation/pages/my_bookings_page.dart';
import '../features/profile/presentation/pages/profile_page.dart';

/// التخطيط الرئيسي للتطبيق مع BottomNavigationBar
/// يدعم 3 أدوار: job_seeker, employer, consultant
class MainLayout extends StatefulWidget {
  final String role;

  const MainLayout({
    super.key,
    required this.role,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;
  late List<_NavItem> _navItems;
  int _jobsNotificationCount = 3;
  int _coursesNotificationCount = 0;
  int _consultationsNotificationCount = 1;
  int _bookingsNotificationCount = 2;

  @override
  void initState() {
    super.initState();
    _getNavItemsForRole();
  }

  /// الحصول على التبويبات حسب الدور
  void _getNavItemsForRole() {
    switch (widget.role.toLowerCase()) {
      case 'job_seeker':
        _navItems = _jobSeekerNavItems;
        break;
      case 'employer':
        _navItems = _employerNavItems;
        break;
      case 'consultant':
        _navItems = _consultantNavItems;
        break;
      default:
        _navItems = _jobSeekerNavItems; // Default
    }
  }

  /// تبويبات الباحث عن عمل
  List<_NavItem> get _jobSeekerNavItems => [
        _NavItem(
          icon: Icons.work_outline,
          label: 'الوظائف',
          page: const JobsListPage(),
          badgeCount: _jobsNotificationCount,
        ),
        _NavItem(
          icon: Icons.school_outlined,
          label: 'الدورات',
          page: const CoursesListPage(),
          badgeCount: _coursesNotificationCount,
        ),
        _NavItem(
          icon: Icons.people_outline,
          label: 'الاستشارات',
          page: const ConsultationsComingSoonPage(),
          badgeCount: 0, // إزالة Badge لأنها Coming Soon
        ),
        _NavItem(
          icon: Icons.person_outline,
          label: 'الملف الشخصي',
          page: const ProfilePage(),
          badgeCount: 0,
        ),
      ];

  /// تبويبات صاحب العمل
  List<_NavItem> get _employerNavItems => [
        _NavItem(
          icon: Icons.dashboard_outlined,
          label: 'لوحة التحكم',
          page: _buildPlaceholderPage('لوحة التحكم', Icons.dashboard_outlined),
        ),
        _NavItem(
          icon: Icons.add_circle_outline,
          label: 'نشر وظيفة',
          page: _buildPlaceholderPage('نشر وظيفة', Icons.add_circle_outline),
        ),
        _NavItem(
          icon: Icons.folder_shared_outlined,
          label: 'المتقدمين',
          page: _buildPlaceholderPage('المتقدمين', Icons.folder_shared_outlined),
        ),
        _NavItem(
          icon: Icons.person_outline,
          label: 'الملف الشخصي',
          page: const ProfilePage(),
          badgeCount: 0,
        ),
      ];

  /// تبويبات الاستشاري
  List<_NavItem> get _consultantNavItems => [
        _NavItem(
          icon: Icons.calendar_today_outlined,
          label: 'التقويم',
          page: _buildPlaceholderPage('التقويم', Icons.calendar_today_outlined),
          badgeCount: 0,
        ),
        _NavItem(
          icon: Icons.bookmark_outline,
          label: 'الحجوزات',
          page: const MyBookingsPage(),
          badgeCount: _bookingsNotificationCount,
        ),
        _NavItem(
          icon: Icons.star_outline,
          label: 'التقييمات',
          page: _buildPlaceholderPage('التقييمات', Icons.star_outline),
          badgeCount: 0,
        ),
        _NavItem(
          icon: Icons.person_outline,
          label: 'الملف الشخصي',
          page: const ProfilePage(),
          badgeCount: 0,
        ),
      ];

  /// بناء صفحة مؤقتة (Placeholder)
  Widget _buildPlaceholderPage(String title, IconData icon) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: AppColors.primary.withOpacity(0.3),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'قريباً...',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // منع الرجوع من الصفحة الرئيسية
        // يمكن إضافة dialog للتأكيد من الخروج
        return false;
      },
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: _navItems.map((item) => item.page).toList(),
        ),
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          backgroundColor: Colors.white,
          elevation: 8,
          items: _navItems.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            
            return BottomNavigationBarItem(
              icon: item.badgeCount > 0
                  ? AnimatedBadge(
                      count: item.badgeCount,
                      show: _currentIndex != index,
                      child: Icon(item.icon),
                    )
                  : Icon(item.icon),
              label: item.label,
            );
          }).toList(),
        ),
      ),
    );
  }
}

/// عنصر التنقل
class _NavItem {
  final IconData icon;
  final String label;
  final Widget page;
  final int badgeCount;

  _NavItem({
    required this.icon,
    required this.label,
    required this.page,
    this.badgeCount = 0,
  });
}
