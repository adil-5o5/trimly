import 'package:flutter/material.dart';
import 'package:trimly/staff/drawer/staff_customer_details.dart';

class StaffDrawer extends StatelessWidget {
  final String shopName;
  final String? branchName;
  final String? city;
  final String? logoUrl;

  const StaffDrawer({
    super.key,
    required this.shopName,
    this.branchName,
    this.city,
    this.logoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xfff7f7f7),
      child: Column(
        children: [
          // ---------- HEADER ----------
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 24),
            decoration: const BoxDecoration(color: Color(0xff1f7a5a)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: ClipOval(
                    child: logoUrl != null && logoUrl!.isNotEmpty
                        ? Image.network(
                            logoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => _fallbackIcon(),
                          )
                        : _fallbackIcon(),
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  shopName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                if (branchName != null)
                  Text(
                    branchName!,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 13,
                    ),
                  ),

                if (city != null)
                  Text(
                    city!,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),

          // ---------- MENU ----------
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                _menuItem(
                  icon: Icons.people_outline,
                  title: "Customers",
                  onTap: () {
                    Navigator.pop(context);
                    // TODO: Navigate to customer list
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StaffCustomerDetails(),
                      ),
                    );
                  },
                ),

                const Divider(height: 30),

                _menuItem(
                  icon: Icons.logout,
                  title: "Logout",
                  color: Colors.red,
                  onTap: () {
                    Navigator.pop(context);
                    _showLogoutDialog(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------- MENU ITEM ----------
  Widget _menuItem({
    required IconData icon,
    required String title,
    Color color = const Color(0xff121212),
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24),
    );
  }

  Widget _fallbackIcon() {
    return const Icon(Icons.store, color: Colors.white, size: 28);
  }

  // ---------- LOGOUT DIALOG ----------
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Perform logout logic
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}
