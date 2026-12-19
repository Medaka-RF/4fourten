import 'package:flutter/material.dart';

const profileAvatarPath = 'assets/images/long_afternoon.jpg';
const _fallbackImagePath = 'assets/images/afternoon.jpg';
const _avatarColors = <String, Color>{
  'ryo': Color(0xFFE57373),
  'nijika': Color(0xFFFFB74D),
  'hijima': Color(0xFF9575CD),
  'jaq': Color(0xFF4DB6AC),
  'medaka': Color(0xFF64B5F6),
  'ado': Color(0xFFF06292),
  'kota': Color(0xFF81C784),
};

const _storyUsers = <({String name, String avatar, String post})>[
  (
    name: 'ryo',
    avatar: 'assets/images/yamada.jpg',
    post: 'assets/images/ryo_post.jpg',
  ),
  (
    name: 'nijika',
    avatar: 'assets/images/nijika.jpg',
    post: 'assets/images/nijika_post.jpg',
  ),
  (
    name: 'hijima',
    avatar: 'assets/images/Ritsu.jpg',
    post: 'assets/images/hijima_post.jpg',
  ),
  (
    name: 'jaq',
    avatar: 'assets/images/jaq.jpg',
    post: 'assets/images/jaq_post.jpg',
  ),
  (
    name: 'medaka',
    avatar: 'assets/images/medaka.jpg',
    post: 'assets/images/medaka_post.jpg',
  ),
  (
    name: 'ado',
    avatar: 'assets/images/ado.jpg',
    post: 'assets/images/ado_post.jpg',
  ),
  (
    name: 'kota',
    avatar: 'assets/images/kota.jpg',
    post: 'assets/images/kota_post.jpg',
  ),
];

class PostData {
  final String user, caption, location, avatar, image;
  final int likes, comments;
  const PostData(
    this.user,
    this.location,
    this.caption,
    this.likes,
    this.comments,
    this.avatar,
    this.image,
  );
}

final _posts = List.generate(6, (i) {
  final user = _storyUsers[i % _storyUsers.length];
  return PostData(
    user.name,
    'Tasikmalaya, Jawa Barat',
    'Hari yang indah untuk jalan-jalan ☀️ #weekend #travel',
    120 + i * 37,
    8 + i * 3,
    user.avatar,
    user.post,
  );
});

// ---------- Homepage ----------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '4fourten',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.favorite_border)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined)),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => Future.delayed(const Duration(seconds: 1)),
        child: ListView(
          children: [
            const StoriesBar(),
            const Divider(height: 1, color: Color(0xFFEFEFEF)),
            for (final p in _posts) PostCard(post: p),
          ],
        ),
      ),
    );
  }
}

// ---------- Stories ----------
class StoriesBar extends StatelessWidget {
  const StoriesBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        itemCount: _storyUsers.length + 1,
        itemBuilder: (context, i) {
          final isMe = i == 0;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                isMe
                    ? _myStory()
                    : _story(
                        _storyUsers[i - 1].avatar,
                        _storyUsers[i - 1].name,
                      ),
                const SizedBox(height: 4),
                SizedBox(
                  width: 68,
                  child: Text(
                    isMe ? 'Cerita Anda' : _storyUsers[i - 1].name,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _story(String avatarPath, String userName) => Container(
    padding: const EdgeInsets.all(2.5),
    decoration: const BoxDecoration(
      shape: BoxShape.circle,
      gradient: LinearGradient(
        colors: [
          Color(0xFFFEDA75),
          Color(0xFFFA7E1E),
          Color(0xFFD62976),
          Color(0xFF962FBF),
        ],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ),
    ),
    child: Container(
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
      ),
      child: LocalAvatar(
        assetPath: avatarPath,
        radius: 29,
        fallbackLabel: userName,
      ),
    ),
  );

  Widget _myStory() => Stack(
    children: [
      const Padding(
        padding: EdgeInsets.all(4.5),
        child: LocalAvatar(assetPath: profileAvatarPath, radius: 33),
      ),
      Positioned(
        right: 0,
        bottom: 0,
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF0095F6),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: const Icon(Icons.add, size: 18, color: Colors.white),
        ),
      ),
    ],
  );
}

// ---------- Kartu postingan ----------
class PostCard extends StatefulWidget {
  final PostData post;
  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool liked = false;
  bool saved = false;
  bool showHeart = false;

  void _doubleTapLike() {
    setState(() {
      liked = true;
      showHeart = true;
    });
    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => showHeart = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.post;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.only(left: 12, right: 4),
          leading: LocalAvatar(
            assetPath: p.avatar,
            radius: 17,
            fallbackLabel: p.user,
          ),
          title: Text(
            p.user,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          subtitle: Text(p.location, style: const TextStyle(fontSize: 12)),
          trailing: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ),
        GestureDetector(
          onDoubleTap: _doubleTapLike,
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              alignment: Alignment.center,
              fit: StackFit.expand,
              children: [
                LocalAssetImage(path: p.image, fit: BoxFit.cover),
                Center(
                  child: AnimatedScale(
                    scale: showHeart ? 1 : 0.4,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutBack,
                    child: AnimatedOpacity(
                      opacity: showHeart ? 1 : 0,
                      duration: const Duration(milliseconds: 250),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 96,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Row(
          children: [
            IconButton(
              onPressed: () => setState(() => liked = !liked),
              icon: Icon(
                liked ? Icons.favorite : Icons.favorite_border,
                color: liked ? Colors.red : Colors.black,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.chat_bubble_outline),
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined)),
            const Spacer(),
            IconButton(
              onPressed: () => setState(() => saved = !saved),
              icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${p.likes + (liked ? 1 : 0)} suka',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                  children: [
                    TextSpan(
                      text: '${p.user} ',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    TextSpan(text: p.caption),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Lihat semua ${p.comments} komentar',
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 2),
              const Text(
                '2 JAM YANG LALU',
                style: TextStyle(color: Colors.grey, fontSize: 10),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}

class LocalAvatar extends StatelessWidget {
  final String assetPath;
  final double radius;
  final String? fallbackLabel;

  const LocalAvatar({
    super.key,
    required this.assetPath,
    required this.radius,
    this.fallbackLabel,
  });

  @override
  Widget build(BuildContext context) => CircleAvatar(
    radius: radius,
    backgroundColor: Colors.white,
    child: ClipOval(
      child: SizedBox.square(
        dimension: radius * 2,
        child: fallbackLabel == null
            ? LocalAssetImage(path: assetPath, fit: BoxFit.cover)
            : Image.asset(
                assetPath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: _avatarColors[fallbackLabel] ?? Colors.blueGrey,
                  alignment: Alignment.center,
                  child: Text(
                    fallbackLabel!.substring(0, 1).toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: radius * 0.9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
      ),
    ),
  );
}

class LocalAssetImage extends StatelessWidget {
  final String path;
  final BoxFit fit;

  const LocalAssetImage({super.key, required this.path, required this.fit});

  @override
  Widget build(BuildContext context) => Image.asset(
    path,
    fit: fit,
    errorBuilder: (context, error, stackTrace) {
      if (path == _fallbackImagePath) {
        return Container(
          color: const Color(0xFFEFEFEF),
          child: const Icon(Icons.broken_image_outlined),
        );
      }
      return Image.asset(
        _fallbackImagePath,
        fit: fit,
        errorBuilder: (context, error, stackTrace) => Container(
          color: const Color(0xFFEFEFEF),
          child: const Icon(Icons.broken_image_outlined),
        ),
      );
    },
  );
}
