import 'package:flutter/material.dart';

class ProfileCard extends StatelessWidget {
  final String avatarPath;
  final String name;
  final String desc;

  const ProfileCard({
    super.key,
    required this.avatarPath,
    required this.name,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // 点击卡片弹出提示，同学版本没有交互
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("查看 $name 的资料")),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundImage: AssetImage(avatarPath),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    desc,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
