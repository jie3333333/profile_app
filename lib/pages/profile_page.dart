import 'package:flutter/material.dart';
import '../widgets/profile_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            ProfileCard(
              avatarPath: "assets/images/photo.png",
              name: "Jack Tan",
              desc: "Mobile Development Student",
            ),
            SizedBox(height: 16),
            ProfileCard(
              avatarPath: "assets/images/photo_2.png",
              name: "Zhang Zhi Xi",
              desc: "Computer Science Student",
            ),
          ],
        ),
      ),
    );
  }
}
