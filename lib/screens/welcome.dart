import 'package:flutter/material.dart';
import 'package:auth/screens/create_mess_screen.dart';
import 'package:auth/screens/history_of_mess_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _showComingSoon(BuildContext context, String screenName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$screenName screen will be connected soon.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const Text(
          'SmartMess',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_none),
            onPressed: () => _showComingSoon(context, 'Notifications'),
          ),
          IconButton(
            tooltip: 'Back to Login',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome banner card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Welcome Back!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Manage your hostel meals, daily tracking, and mess history in one place.',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white24,
                    child: const Icon(
                      Icons.restaurant_menu,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Mess status summary card
            Card(
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildSummaryItem(
                      icon: Icons.check_circle_outline,
                      label: 'Mess Status',
                      value: 'Active',
                      color: Colors.green,
                    ),
                    _buildSummaryItem(
                      icon: Icons.fastfood_outlined,
                      label: 'Meals Today',
                      value: '3 Meals',
                      color: Colors.teal,
                    ),
                    _buildSummaryItem(
                      icon: Icons.receipt_long_outlined,
                      label: 'This Month',
                      value: 'Rs. 4,500',
                      color: Colors.blueGrey,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Dashboard Menu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 12),

            // Quick navigation grid for SmartMess screens
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: [
                _buildModuleCard(
                  context: context,
                  title: 'Create Mess',
                  subtitle: 'Set menu & plan',
                  icon: Icons.add_circle_outline,
                  color: Colors.teal,
                ),
                _buildModuleCard(
                  context: context,
                  title: 'Mess Tracking',
                  subtitle: 'Daily meal status',
                  icon: Icons.track_changes,
                  color: Colors.blue,
                ),
                _buildModuleCard(
                  context: context,
                  title: 'History of Mess',
                  subtitle: 'Past meals & bills',
                  icon: Icons.history,
                  color: Colors.orange,
                ),
                _buildModuleCard(
                  context: context,
                  title: 'Chat Bot',
                  subtitle: 'SmartMess helper',
                  icon: Icons.chat_bubble_outline,
                  color: Colors.indigo,
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Today's Meal Schedule",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 10),

            Card(
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: const [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE0F2F1),
                      child: Icon(Icons.free_breakfast, color: Colors.teal),
                    ),
                    title: Text(
                      'Breakfast',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Paratha, Egg & Chai'),
                    trailing: Text(
                      '8:00 AM',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE0F2F1),
                      child: Icon(Icons.lunch_dining, color: Colors.teal),
                    ),
                    title: Text(
                      'Lunch',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Chicken Biryani & Raita'),
                    trailing: Text(
                      '1:30 PM',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE0F2F1),
                      child: Icon(Icons.dinner_dining, color: Colors.teal),
                    ),
                    title: Text(
                      'Dinner',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Daal Chawal & Salad'),
                    trailing: Text(
                      '8:00 PM',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
      ],
    );
  }

  Widget _buildModuleCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      color: Colors.white,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (title == 'Create Mess') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CreateMessScreen()),
            );
          } else if (title == 'History of Mess') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HistoryOfMessScreen(),
              ),
            );
          } else {
            _showComingSoon(context, title);
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: color.withValues(alpha: 0.12),
                child: Icon(icon, color: color, size: 22),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
