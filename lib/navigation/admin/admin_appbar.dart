import 'package:flutter/material.dart';

class AdminAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String shopName;
  final String? logoUrl; // optional network logo

  const AdminAppBar({super.key, required this.shopName, this.logoUrl});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xff1f7a5a), // ✅ primary green
      elevation: 2,
      automaticallyImplyLeading: false,

      title: Row(
        children: [
          // -------- Shop Logo --------
          Container(
            width: 40,
            height: 40,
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

          const SizedBox(width: 12),

          // -------- Shop Name --------
          Expanded(
            child: Text(
              shopName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),

      // -------- Menu Icon (opens drawer) --------
      actions: [
        Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white, size: 28),
            onPressed: () {
              Scaffold.of(context).openEndDrawer(); // ✅ sliding drawer
            },
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _defaultLogo() {
    return const Icon(Icons.store, color: Colors.white, size: 20);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
