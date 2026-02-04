import 'package:flutter/material.dart';

class StaffAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String shopName;
  final String? branchName;
  final String? logoUrl;

  const StaffAppBar({
    super.key,
    required this.shopName,
    this.branchName,
    this.logoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xff1f7a5a),
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          // -------- LOGO --------
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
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

          const SizedBox(width: 12),

          // -------- NAME --------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  shopName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (branchName != null)
                  Text(
                    branchName!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
      actions: [
        Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, size: 28, color: Colors.white),
            onPressed: () {
              Scaffold.of(context).openEndDrawer();
            },
          ),
        ),
        const SizedBox(width: 6),
      ],
    );
  }

  Widget _fallbackIcon() {
    return const Icon(Icons.store, color: Colors.white, size: 22);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
