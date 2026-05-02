import 'package:flutter/material.dart';

/// AppBar institucional reutilizable (icono + título + búsqueda opcional).
class OnpeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const OnpeAppBar({
    super.key,
    required this.title,
    this.showSearch = true,
    this.onSearch,
  });

  final String title;
  final bool showSearch;
  final VoidCallback? onSearch;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const Padding(
        padding: EdgeInsets.only(left: 8),
        child: Icon(Icons.account_balance, color: Colors.white, size: 26),
      ),
      title: Text(title.toUpperCase()),
      actions: [
        if (showSearch)
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: onSearch ?? () {},
            tooltip: 'Buscar',
          ),
      ],
    );
  }
}
