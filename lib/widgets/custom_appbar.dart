import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showProfile;

  const CustomAppBar({super.key, this.title = '', this.showProfile = true});

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
            ),
            if (showProfile)
              CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage('assets/images/profile_placeholder.png'),
              )
          ],
        ),
      ),
    );
  }
}
