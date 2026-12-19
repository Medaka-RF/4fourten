import 'package:flutter/material.dart';

import 'home.dart'; // memakai PostData & PostCard dari homepage

// ---------- Data dummy profil ----------
const _name = 'Long Afternoon';
const _handle = '@long_afternoon';
const _coverImage = 'assets/images/long_afternoon_cover.jpg';
const _photos = [
  'assets/images/long_afternoon_photo_1.jpg',
  'assets/images/long_afternoon_photo_2.jpg',
  'assets/images/long_afternoon_photo_3.jpg',
  'assets/images/long_afternoon_photo_4.jpg',
  'assets/images/long_afternoon_photo_5.jpg',
];
const _videos = [
  'assets/images/long_afternoon_video_1.jpg',
  'assets/images/long_afternoon_video_2.jpg',
  'assets/images/long_afternoon_video_3.jpg',
];
const _profilePosts = [
  'assets/images/long_afternoon_post_1.jpg',
  'assets/images/long_afternoon_post_2.jpg',
  'assets/images/long_afternoon_post_3.jpg',
];

final _myPosts = List.generate(
  3,
  (i) => PostData(
    'long_afternoon',
    'Tasikmalaya, Jawa Barat',
    'Sore hari yang tenang 🌇 #longafternoon #photo #travel',
    340 + i * 52,
    12 + i * 4,
    profileAvatarPath,
    _profilePosts[i],
  ),
);

// ---------- Halaman profil ----------
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const _Header(),
          const SizedBox(height: 8),
          _SectionTitle('Photo', onTap: () {}),
          const _PhotoGrid(),
          const SizedBox(height: 16),
          _SectionTitle('Video', onTap: () {}),
          const _VideoRow(),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFEFEFEF)),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              'Postingan',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          for (final p in _myPosts) PostCard(post: p),
        ],
      ),
    );
  }
}

// ---------- Header: cover + avatar + info ----------
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Cover
        SizedBox(height: 230, width: double.infinity, child: _Img(_coverImage)),
        // Tombol atas
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _roundBtn(Icons.arrow_back),
                _roundBtn(Icons.settings_outlined),
              ],
            ),
          ),
        ),
        // Kartu putih berisi info
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(top: 190),
          padding: const EdgeInsets.fromLTRB(16, 56, 16, 8),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            children: [
              const Text(
                _name,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              const Text(_handle, style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: ['#travel', '#photo', '#instagram', '#longafternoon']
                    .map(
                      (t) => Chip(
                        label: Text(t, style: const TextStyle(fontSize: 12)),
                        visualDensity: VisualDensity.compact,
                        backgroundColor: const Color(0xFFF2F2F2),
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _stat('${_myPosts.length}', 'Post'),
                  _stat('2.2T', 'Followers'),
                  _stat('', 'Following'),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF0095F6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Follow'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Pesan'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Avatar menimpa cover
        const Positioned(
          top: 145,
          left: 0,
          right: 0,
          child: Center(
            child: CircleAvatar(
              radius: 49,
              backgroundColor: Colors.white,
              child: LocalAvatar(assetPath: profileAvatarPath, radius: 45),
            ),
          ),
        ),
      ],
    );
  }

  Widget _roundBtn(IconData icon) => Container(
    margin: const EdgeInsets.only(top: 4),
    decoration: const BoxDecoration(
      color: Colors.black38,
      shape: BoxShape.circle,
    ),
    child: IconButton(
      onPressed: () {},
      icon: Icon(icon, color: Colors.white),
    ),
  );

  Widget _stat(String value, String label) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
      Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
    ],
  );
}

// ---------- Judul section + panah ----------
class _SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  const _SectionTitle(this.title, {required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 8, 8),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const Spacer(),
          IconButton(
            onPressed: onTap,
            icon: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ],
      ),
    );
  }
}

// ---------- Grid foto: 1 besar + 4 kecil ----------
class _PhotoGrid extends StatelessWidget {
  const _PhotoGrid();

  @override
  Widget build(BuildContext context) {
    Widget tile(int i) => AspectRatio(
      aspectRatio: 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: _Img(_photos[i]),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: tile(0)),
          const SizedBox(width: 6),
          Expanded(
            flex: 2,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: tile(1)),
                    const SizedBox(width: 6),
                    Expanded(child: tile(2)),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(child: tile(3)),
                    const SizedBox(width: 6),
                    Expanded(child: tile(4)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Baris video ----------
class _VideoRow extends StatelessWidget {
  const _VideoRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _videos.length,
        separatorBuilder: (_, __) => const SizedBox(width: 6),
        itemBuilder: (context, i) => AspectRatio(
          aspectRatio: 3 / 4,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _Img(_videos[i]),
                const Center(
                  child: Icon(
                    Icons.play_circle_fill,
                    color: Colors.white70,
                    size: 40,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------- Gambar dengan placeholder ----------
class _Img extends StatelessWidget {
  final String assetPath;
  const _Img(this.assetPath);

  @override
  Widget build(BuildContext context) {
    return LocalAssetImage(path: assetPath, fit: BoxFit.cover);
  }
}
