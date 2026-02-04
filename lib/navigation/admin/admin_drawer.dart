import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trimly/admin/drawer/add_services.dart';
import 'package:trimly/admin/drawer/customers.dart';
import 'package:trimly/admin/drawer/many_code_drawer.dart';
import 'package:trimly/admin/setup/one_code.dart';
import 'package:trimly/auth/phone_number_screen.dart';

class AdminDrawer extends StatelessWidget {
  final String shopName;
  final String city;
  final String? logoUrl;
  final bool isManyBranch;

  const AdminDrawer({
    super.key,
    required this.shopName,
    required this.city,
    this.logoUrl,
    this.isManyBranch = false,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xfff7f7f7),
      child: Column(
        children: [
          // ================= HEADER =================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
            decoration: const BoxDecoration(color: Color(0xff1f7a5a)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Shop Logo
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.2),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: ClipOval(
                    child: logoUrl != null && logoUrl!.isNotEmpty
                        ? Image.network(
                            logoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => _defaultLogo(),
                          )
                        : _defaultLogo(),
                  ),
                ),

                const SizedBox(height: 14),

                // Shop Name
                Text(
                  shopName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                // City
                Text(
                  city,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // ================= MENU =================
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                _menuItem(
                  icon: Icons.dashboard,
                  title: "Dashboard",
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                _menuItem(
                  icon: Icons.content_cut,
                  title: "Services",
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => AddServicePage()),
                    );
                  },
                ),
                _menuItem(
                  icon: Icons.people,
                  title: "Customers",
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => CustomerPage()),
                    );
                  },
                ),

                _menuItem(
                  icon: Icons.qr_code_2,
                  title: isManyBranch ? "Branch Codes" : "Staff Code",
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => isManyBranch ? const ManyCodeDrawer() : const OneCode(),
                      ),
                    );
                  },
                ),
                _menuItem(
                  icon: Icons.workspace_premium,
                  title: "Subscribe",
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),

          // ================= LOGOUT =================
          Padding(
            padding: const EdgeInsets.all(16),
            child: ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                "Logout",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w500,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              tileColor: Colors.red.withOpacity(0.05),
              onTap: () {
                _showLogoutDialog(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  // ================= MENU ITEM =================
  Widget _menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xff121212)),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xff121212),
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
    );
  }

  // ================= DEFAULT LOGO =================
  Widget _defaultLogo() {
    return const Icon(Icons.store, color: Colors.white, size: 28);
  }

  // ================= LOGOUT DIALOG =================
  void _showLogoutDialog(BuildContext parentContext) {
    showDialog(
      context: parentContext,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              try {
                // Sign out from Firebase
                await FirebaseAuth.instance.signOut();
                
                if (context.mounted) {
                  // Navigate to login screen and clear all previous routes
                  Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const PhoneNumberScreen()),
                    (route) => false,
                  );
                }
              } catch (e) {
                debugPrint("Logout error: $e");
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(parentContext).showSnackBar(
                    SnackBar(content: Text("Error logging out: $e")),
                  );
                }
              }
            },
            child: const Text("Logout", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

