import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/auth_controller.dart';

ThemeData _lightTheme = ThemeData(
  brightness: Brightness.light,
  primarySwatch: Colors.blue,
);

ThemeData _darkTheme = ThemeData(
  brightness: Brightness.dark,
  primarySwatch: Colors.blue,
);

class ThemeNotifier extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}

class SettingPage extends StatefulWidget {
  @override
  _SettingPageState createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _notifikasi = true;
  bool _darkMode = false;
  bool _bahasa = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthController>(context);

    return ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: Consumer<ThemeNotifier>(
        builder: (context, themeNotifier, child) {
          return MaterialApp(
            theme: themeNotifier.isDarkMode ? _darkTheme : _lightTheme,
            home: Scaffold(
              body: CustomScrollView(
                slivers: [
                  // 🔷 SLIVER APP BAR DENGAN GRADIENT
                  SliverAppBar(
                    expandedHeight: 180,
                    pinned: true,
                    flexibleSpace: FlexibleSpaceBar(
                      centerTitle: true, // Center the title
                      background: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFF001F3F), Color(0xFF001B2E)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.settings,
                                  size: 50,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // 📋 CONTENT
                  SliverToBoxAdapter(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 👤 INFO AKUN
                              _buildSectionTitle("👤 Akun"),
                              SizedBox(height: 10),
                              _buildCard([
                                _buildListTile(
                                  icon: Icons.person,
                                  iconColor: Colors.blue,
                                  title: "Nama Pengguna",
                                  subtitle: auth.username ?? "Belum login",
                                  trailing: Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ),
                                _buildDivider(),
                                _buildListTile(
                                  icon: Icons.email,
                                  iconColor: Colors.orange,
                                  title: "Email",
                                  subtitle:
                                      "${auth.username ?? 'user'}@gmail.com",
                                  trailing: Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ),
                              ]),

                              SizedBox(height: 25),

                              // ⚙️ PENGATURAN APLIKASI
                              _buildSectionTitle("⚙️ Pengaturan Aplikasi"),
                              SizedBox(height: 10),
                              _buildCard([
                                _buildSwitchTile(
                                  icon: Icons.notifications,
                                  iconColor: Colors.red,
                                  title: "Notifikasi",
                                  subtitle: "Terima notifikasi push",
                                  value: _notifikasi,
                                  onChanged: (val) {
                                    setState(() => _notifikasi = val);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          val
                                              ? "Notifikasi diaktifkan"
                                              : "Notifikasi dinonaktifkan",
                                        ),
                                        behavior: SnackBarBehavior.floating,
                                        duration: Duration(seconds: 1),
                                      ),
                                    );
                                  },
                                ),
                                _buildDivider(),
                                _buildSwitchTile(
                                  icon: Icons.dark_mode,
                                  iconColor: Colors.purple,
                                  title: "Mode Gelap",
                                  subtitle: "Tampilan lebih gelap",
                                  value: _darkMode,
                                  onChanged: (val) {
                                    setState(() => _darkMode = val);
                                    themeNotifier.toggleTheme();
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          val
                                              ? "Mode gelap diaktifkan"
                                              : "Mode terang diaktifkan",
                                        ),
                                        behavior: SnackBarBehavior.floating,
                                        duration: Duration(seconds: 1),
                                      ),
                                    );
                                  },
                                ),
                                _buildDivider(),
                                _buildSwitchTile(
                                  icon: Icons.language,
                                  iconColor: Colors.green,
                                  title: "Bahasa Indonesia",
                                  subtitle: "Default bahasa Indonesia",
                                  value: _bahasa,
                                  onChanged: (val) {
                                    setState(() => _bahasa = val);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          val
                                              ? "Bahasa Indonesia dipilih"
                                              : "Bahasa Inggris dipilih",
                                        ),
                                        behavior: SnackBarBehavior.floating,
                                        duration: Duration(seconds: 1),
                                      ),
                                    );
                                  },
                                ),
                              ]),

                              SizedBox(height: 25),

                              //  TENTANG
                              _buildSectionTitle(" Tentang"),
                              SizedBox(height: 10),
                              _buildCard([
                                _buildListTile(
                                  icon: Icons.info,
                                  iconColor: Colors.teal,
                                  title: "Versi Aplikasi",
                                  subtitle: "1.0.0",
                                  trailing: Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ),
                                _buildDivider(),
                                _buildListTile(
                                  icon: Icons.description,
                                  iconColor: Colors.indigo,
                                  title: "Ketentuan Layanan",
                                  subtitle: "Baca syarat & ketentuan",
                                  trailing: Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ),
                                _buildDivider(),
                                _buildListTile(
                                  icon: Icons.privacy_tip,
                                  iconColor: Colors.amber,
                                  title: "Kebijakan Privasi",
                                  subtitle: "Lihat kebijakan privasi",
                                  trailing: Icon(
                                    Icons.chevron_right,
                                    color: Colors.grey,
                                  ),
                                ),
                              ]),

                              SizedBox(height: 30),

                              //  LOGOUT BUTTON
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    auth.logout();
                                    Navigator.pushNamedAndRemoveUntil(
                                      context,
                                      '/login',
                                      (route) => false,
                                    );
                                  },
                                  icon: Icon(Icons.logout),
                                  label: Text("Logout"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    elevation: 5,
                                  ),
                                ),
                              ),

                              SizedBox(height: 20),

                              //  FOOTER
                              Center(
                                child: Text(
                                  "Made with ❤️ Flutter UTS",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ),

                              SizedBox(height: 10),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  //  WIDGET HELPERS

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.grey[800],
      ),
    );
  }

  Widget _buildCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[600], fontSize: 13),
      ),
      trailing: trailing,
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      leading: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor, size: 24),
      ),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: Colors.grey[600], fontSize: 13),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Color(0xFF667eea),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      indent: 70,
      endIndent: 20,
      color: Colors.grey[200],
    );
  }
}
