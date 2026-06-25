// week02 — 위젯 & 레이아웃
//
// 목표: Column / Row / Stack / Container / Padding 등 레이아웃 위젯으로
// "프로필 카드" 화면을 조립한다. 위젯을 레고 블록처럼 중첩하는 감각을 익힌다.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week02 Widgets & Layout',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Week 02 · 프로필 카드')),
      // SingleChildScrollView: 내용이 화면보다 길어도 스크롤되게 함
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const <Widget>[
            ProfileHeader(),
            SizedBox(height: 16),
            StatsRow(),
            SizedBox(height: 16),
            AboutCard(),
          ],
        ),
      ),
    );
  }
}

// --- 1) Stack으로 겹쳐 그리기: 배경 위에 아바타를 올림 ---
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Stack(
      alignment: Alignment.bottomCenter,
      clipBehavior: Clip.none,
      children: <Widget>[
        // 배경 배너
        Container(
          height: 120,
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        // 배너 아래로 살짝 내려온 아바타 (Positioned로 위치 조정)
        Positioned(
          bottom: -32,
          child: CircleAvatar(
            radius: 44,
            backgroundColor: colors.surface,
            child: CircleAvatar(
              radius: 40,
              backgroundColor: colors.primary,
              child: Text(
                'K',
                style: TextStyle(fontSize: 32, color: colors.onPrimary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// --- 2) Row로 가로 배치: 팔로워/팔로잉/게시물 통계 ---
class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40), // 아바타가 내려온 만큼 여백
      child: Column(
        children: <Widget>[
          Text('김플러터', style: Theme.of(context).textTheme.headlineSmall),
          const Text('Flutter 입문자 · Seoul'),
          const SizedBox(height: 16),
          Row(
            // 3개를 균등하게 펼침
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const <Widget>[
              _Stat(label: '게시물', value: '24'),
              _Stat(label: '팔로워', value: '1.2k'),
              _Stat(label: '팔로잉', value: '180'),
            ],
          ),
        ],
      ),
    );
  }
}

// 작은 재사용 위젯: 위에 숫자, 아래에 라벨
class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(value, style: Theme.of(context).textTheme.titleLarge),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

// --- 3) Card + Padding + Column으로 소개 영역 ---
class AboutCard extends StatelessWidget {
  const AboutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const <Widget>[
            Text('소개', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              '12주 Flutter 코드랩을 따라가며 Bloc과 클린 아키텍처, '
              'Firebase, 온디바이스 AI까지 배우는 중입니다.',
            ),
            SizedBox(height: 12),
            Row(
              children: <Widget>[
                Chip(label: Text('#Flutter')),
                SizedBox(width: 8),
                Chip(label: Text('#Dart')),
                SizedBox(width: 8),
                Chip(label: Text('#Bloc')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
