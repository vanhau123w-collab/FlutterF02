import 'dart:async';
import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 10), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/login-manager');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1A1F3C),
              Color(0xFF2E3B5B),
              Color(0xFF48567B),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 50),
              const Icon(Icons.groups_outlined, color: Colors.white, size: 80),
              const SizedBox(height: 30),
              const Text(
                'ĐỘI NGŨ PHÁT TRIỂN',
                style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: 3),
              ),
              const SizedBox(height: 10),
              const Text(
                'Dự án Đặc Sản Việt',
                style: TextStyle(color: Colors.white60, fontSize: 16, fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 80),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildMemberCard('Thành viên 1', 'Manager / Dev'),
                  _buildMemberCard('Thành viên 2', 'UI/UX Design'),
                  _buildMemberCard('Thành viên 3', 'Data Specialist'),
                ],
              ),
              const Spacer(),
              const Column(
                children: [
                  SizedBox(width: 40, height: 40, child: CircularProgressIndicator(strokeWidth: 3, valueColor: AlwaysStoppedAnimation<Color>(Colors.white70))),
                  SizedBox(height: 15),
                  Text('Đang chuyển sang trang Đăng nhập...', style: TextStyle(color: Colors.white38, fontSize: 13)),
                  SizedBox(height: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMemberCard(String name, String role) {
    return Column(
      children: [
        Container(
          width: 75,
          height: 75,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))],
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.05)]),
            border: Border.all(color: Colors.white24, width: 1.5),
          ),
          child: const Center(child: Icon(Icons.person_outline, color: Colors.white, size: 35)),
        ),
        const SizedBox(height: 15),
        Text(name, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(role, style: const TextStyle(color: Colors.white54, fontSize: 11)),
      ],
    );
  }
}
