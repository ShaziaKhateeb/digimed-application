import 'package:digimedindia/screens/nearby_pharma/pharma_screen.dart';
import 'package:digimedindia/screens/profile/profile.dart';
import 'package:digimedindia/screens/quick_checkup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';

const _kPrimary = Color(0xFF6C63FF);
const _kBg = Color(0xFFF3F5FA);

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _kBg,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          translate('home.user_name'),
          style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            tooltip: translate('home.select_language'),
            icon: const Icon(Icons.language, color: Colors.black87),
            onPressed: () => _showLanguageDialog(context),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),

      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(translate('home.user_name')),
              accountEmail: Text(FirebaseAuth.instance.currentUser?.email ?? ''),
              currentAccountPicture: const CircleAvatar(
                backgroundImage: NetworkImage('https://i.pravatar.cc/120?img=11'),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(translate('profile.profile')),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(
                      userId: FirebaseAuth.instance.currentUser!.uid,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting row
              Row(
                children: [
                  const CircleAvatar(radius: 22, backgroundImage: NetworkImage('https://i.pravatar.cc/100?img=12')),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Good morning!", style: TextStyle(color: Colors.black54, fontSize: 12)),
                        Text("Sajibur Rahman", style: TextStyle(fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.settings_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Big headline
              Text(
                translate('home.healthcare_services'), // keep your key or replace text
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, height: 1.2),
              ),
              const SizedBox(height: 6),
              Text(
                translate('home.choose_services'),
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 14),

              // Search + mic
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4))],
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search a doctor, medicines, etc…",
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  _RoundedIconBtn(icon: Icons.mic_none, onTap: () {}),
                ],
              ),
              const SizedBox(height: 20),

              // Quick Actions (2×2 like the reference)
              const _SectionHeader(title: "Quick Actions"),
              const SizedBox(height: 10),
              const _QuickActionsGrid(),
              const SizedBox(height: 22),

              // Upcoming Appointments
              const _SectionHeader(title: "Upcoming Appointments", trailing: "View All"),
              const SizedBox(height: 10),
              const _AppointmentCard(),
              const SizedBox(height: 22),

              // Popular Doctors
              const _SectionHeader(title: "Popular Doctors", trailing: "View All"),
              const SizedBox(height: 10),
              const _ChipsRow(),
              const SizedBox(height: 12),
              const _DoctorCard(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),

      // Bottom navigation like the mock
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.event_note_outlined), label: 'Appointments'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }

  // ---------- Language dialog (unchanged logic) ----------
  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              Icon(Icons.language, color: Colors.blue[600]),
              const SizedBox(width: 12),
              Text(
                translate('home.select_language'),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildLanguageOption(context, translate('home.english'), '🇺🇸', 'en'),
              const SizedBox(height: 8),
              _buildLanguageOption(context, translate('home.hindi'), '🇮🇳', 'hi'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              style: TextButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: Text(translate('home.cancel'), style: TextStyle(color: Colors.grey[600])),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLanguageOption(BuildContext context, String title, String flag, String languageCode) {
    final currentLocale = LocalizedApp.of(context).delegate.currentLocale.languageCode;
    final isSelected = currentLocale == languageCode;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isSelected ? Colors.blue[300]! : Colors.grey[300]!, width: 2),
        color: isSelected ? Colors.blue[50] : Colors.transparent,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Text(flag, style: const TextStyle(fontSize: 24)),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? Colors.blue[700] : Colors.black87,
          ),
        ),
        trailing: isSelected
            ? Icon(Icons.check_circle, color: Colors.blue[600])
            : Icon(Icons.radio_button_unchecked, color: Colors.grey[400]),
        onTap: () {
          if (!isSelected) {
            changeLocale(context, languageCode);
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(languageCode == 'hi' ? 'भाषा बदल दी गई' : 'Language changed'),
                backgroundColor: Colors.green[600],
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },
      ),
    );
  }
}

// ================== UI Partials ==================

class _RoundedIconBtn extends StatelessWidget {
  const _RoundedIconBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4))],
        ),
        child: Icon(icon, color: Colors.black87),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.trailing});
  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        const Spacer(),
        if (trailing != null) Text(trailing!, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  const _QuickActionsGrid();

  @override
  Widget build(BuildContext context) {
    final items = [
      _QuickActionItem(
        title: "Health Checkup",
        icon: Icons.monitor_heart_outlined,
        color: _kPrimary,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => MinimalHealthCheckupScreen()),
          );
        },
      ),
      _QuickActionItem(
        title: "Online Doctor",
        icon: Icons.video_call_outlined,
        color: const Color(0xFF4CC9FE),
        onTap: () => Navigator.pushNamed(context, '/online-doctor'),
      ),
      _QuickActionItem(
        title: "Pharmacies",
        icon: Icons.local_pharmacy_outlined,
        color: const Color(0xFF34C759),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => NearbyPharmacies()),
          );
        },
      ),
      _QuickActionItem(
        title: "Emergency SOS",
        icon: Icons.emergency_outlined,
        color: const Color(0xFFFF3B30),
        onTap: () => Navigator.pushNamed(context, '/emergency-sos'),
      ),
    ];

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.9,
      ),
      itemBuilder: (context, i) => _QuickActionCard(item: items[i]),
    );
  }
}

class _QuickActionItem {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  _QuickActionItem({required this.title, required this.icon, required this.color, required this.onTap});
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({required this.item});
  final _QuickActionItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4))],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: item.color.withOpacity(.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: item.color),
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600))),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  const _AppointmentCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _kPrimary,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Color(0x22000000), blurRadius: 14, offset: Offset(0, 6))],
      ),
      padding: const EdgeInsets.all(16),
      child: DefaultTextStyle(
        style: const TextStyle(color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=5')),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Dr. Ali Khan", style: TextStyle(fontWeight: FontWeight.w700)),
                      Text("Cardiology", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                IconButton(onPressed: () {}, icon: const Icon(Icons.videocam_outlined, color: Colors.white)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Icon(Icons.event, color: Colors.white70, size: 20),
                SizedBox(width: 6),
                Expanded(child: Text("18 Nov, Monday")),
                Icon(Icons.schedule, color: Colors.white70, size: 20),
                SizedBox(width: 6),
                Expanded(child: Text("8:00 pm – 8:30 pm")),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("Re-Schedule"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _kPrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("View Profile"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ChipsRow extends StatefulWidget {
  const _ChipsRow();
  @override
  State<_ChipsRow> createState() => _ChipsRowState();
}

class _ChipsRowState extends State<_ChipsRow> {
  int _index = 0;
  final chips = const ["All", "Cardiology", "Dermatology", "Neurology"];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        for (int i = 0; i < chips.length; i++)
          ChoiceChip(
            label: Text(chips[i]),
            selected: _index == i,
            onSelected: (_) => setState(() => _index = i),
            selectedColor: _kPrimary.withOpacity(.15),
            labelStyle: TextStyle(
              color: _index == i ? _kPrimary : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

class _DoctorCard extends StatelessWidget {
  const _DoctorCard();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(18),
        boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4))],
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          const CircleAvatar(radius: 26, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=15')),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Dr. Ali Khan", style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 2),
                Text("Cardiology", style: TextStyle(color: Colors.black54)),
                SizedBox(height: 6),
                Row(
                  children: [
                    Icon(Icons.star, color: Color(0xFFFFC107), size: 18),
                    SizedBox(width: 4),
                    Text("4.9  •  190 Reviews", style: TextStyle(color: Colors.black54)),
                  ],
                )
              ],
            ),
          ),
          IconButton(onPressed: () {}, icon: const Icon(Icons.bookmark_add_outlined))
        ],
      ),
    );
  }
}
