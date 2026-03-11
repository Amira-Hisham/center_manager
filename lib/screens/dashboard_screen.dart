import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Welcome to Center Matrix Team',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.logout, color: Colors.white),
              onPressed: () => _showLogoutDialog(context),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: const [Color(0xFFF0F8FF), Color(0xFFD4F1F9)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: (constraints.maxWidth / 2) / (constraints.maxHeight / 2.5),
                children: [
                  _buildDashboardCard(
                    title: 'إضافة طالب',
                    icon: Icons.person_add,
                    onTap: () {
                      _navigateToUnderConstruction(context, 'إضافة طالب');
                    },
                  ),
                  _buildDashboardCard(
                    title: 'الحسابات',
                    icon: Icons.account_balance_wallet,
                    onTap: () {
                      _navigateToUnderConstruction(context, 'الحسابات');
                    },
                  ),
                  _buildDashboardCard(
                    title: 'الحضور',
                    icon: Icons.checklist,
                    onTap: () {
                      _navigateToUnderConstruction(context, 'الحضور');
                    },
                  ),
                  _buildDashboardCard(
                    title: 'قائمة الطلاب',
                    icon: Icons.people,
                    onTap: () {
                      _navigateToUnderConstruction(context, 'قائمة الطلاب');
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardCard({required String title, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.white, Color(0xFFF0F8FF)],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF89CFF0).withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: const Color(0xFF89CFF0).withOpacity(0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF89CFF0).withOpacity(0.1),
                shape: BoxShape.circle,
                ),
              child: Icon(icon, size: 36, color: const Color(0xFF89CFF0)),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF555555))),
          ],
        ),
      ),
    );
  }

  void _navigateToUnderConstruction(BuildContext context, String pageName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text(pageName),
            backgroundColor: const Color(0xFF89CFF0),
          ),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.construction, size: 80, color: Colors.grey),
                const SizedBox(height: 20),
                Text(
                  'صفحة $pageName تحت الإنشاء',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text('سيتم إضافة المحتوى قريبًا'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تسجيل الخروج', style: TextStyle(color: Color(0xFF555555))),
        content: const Text('هل أنت متأكد أنك تريد تسجيل الخروج؟', style: TextStyle(color: Color(0xFF777777))),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء', style: TextStyle(color: Color(0xFF89CFF0))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreenPlaceholder()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF89CFF0),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}

// صفحة تسجيل دخول مؤقتة
class LoginScreenPlaceholder extends StatelessWidget {
  const LoginScreenPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسجيل الدخول'),
        backgroundColor: const Color(0xFF89CFF0),
      ),
      body: const Center(
        child: Text('صفحة تسجيل الخروج - تحت الإنشاء'),
      ),
    );
  }
}