import 'package:flutter/material.dart';

class PostData {
  final String user, caption, location, avatar, image;
  final int likes, comments;
  const PostData(this.user, this.location, this.caption, this.likes,
      this.comments, this.avatar, this.image);
}

const _users = ['ryo', 'nijika', 'hijima', 'jaq', 'medaka', 'ado', 'kota'];

final _posts = List.generate(
  6,
  (i) => PostData(
    _users[i % _users.length],
    'Tasikmalaya, Jawa Barat',
    'Hari yang indah untuk jalan-jalan ☀️ #weekend #travel',
    120 + i * 37,
    8 + i * 3,
    'https://i.pravatar.cc/150?img=${i + 10}',
    'https://picsum.photos/seed/post$i/800/800',
  ),
);

// ---------- Homepage ----------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '4four',
          style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic),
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
      height: 104,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        itemCount: _users.length + 1,
        itemBuilder: (context, i) {
          final isMe = i == 0;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                isMe ? _myStory() : _story(i),
                const SizedBox(height: 4),
                SizedBox(
                  width: 68,
                  child: Text(isMe ? 'Cerita Anda' : _users[i - 1],
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _story(int i) => Container(
        padding: const EdgeInsets.all(2.5),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              Color(0xFFFEDA75),
              Color(0xFFFA7E1E),
              Color(0xFFD62976),
              Color(0xFF962FBF)
            ],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration:
              const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
          child: CircleAvatar(
            radius: 29,
            backgroundImage:
                NetworkImage('https://i.pravatar.cc/150?img=${i + 20}'),
          ),
        ),
      );

  Widget _myStory() => Stack(
        children: [
          const Padding(
            padding: EdgeInsets.all(4.5),
            child: CircleAvatar(
              radius: 33,
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
            ),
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
          leading:
              CircleAvatar(radius: 17, backgroundImage: NetworkImage(p.avatar)),
          title: Text(p.user,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          subtitle: Text(p.location, style: const TextStyle(fontSize: 12)),
          trailing:
              IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ),
        GestureDetector(
          onDoubleTap: _doubleTapLike,
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              alignment: Alignment.center,
              fit: StackFit.expand,
              children: [
                Image.network(
                  p.image,
                  fit: BoxFit.cover,
                  loadingBuilder: (c, child, progress) => progress == null
                      ? child
                      : Container(color: const Color(0xFFEFEFEF)),
                  errorBuilder: (c, e, s) => Container(
                    color: const Color(0xFFEFEFEF),
                    child: const Icon(Icons.broken_image_outlined),
                  ),
                ),
                Center(
                  child: AnimatedScale(
                    scale: showHeart ? 1 : 0.4,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutBack,
                    child: AnimatedOpacity(
                      opacity: showHeart ? 1 : 0,
                      duration: const Duration(milliseconds: 250),
                      child: const Icon(Icons.favorite,
                          color: Colors.white, size: 96),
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
                icon: const Icon(Icons.chat_bubble_outline)),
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
              Text('${p.likes + (liked ? 1 : 0)} suka',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                  children: [
                    TextSpan(
                        text: '${p.user} ',
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    TextSpan(text: p.caption),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Text('Lihat semua ${p.comments} komentar',
                  style: const TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 2),
              const Text('2 JAM YANG LALU',
                  style: TextStyle(color: Colors.grey, fontSize: 10)),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}