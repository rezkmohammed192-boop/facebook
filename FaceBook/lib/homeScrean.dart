import 'package:flutter/material.dart';

class PostModel {
  final String profileName;
  final String profileImage;
  final String time;
  final String postImage;

  PostModel({
    required this.profileName,
    required this.profileImage,
    required this.time,
    required this.postImage,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<PostModel> posts = [
      PostModel(
        profileName: 'Route',
        profileImage: 'assets/images/route.png',
        time: '8h',
        postImage: 'assets/images/post.png',
      ),
      PostModel(
        profileName: 'Route',
        profileImage: 'assets/images/route.png',
        time: '9h',
        postImage: 'assets/images/post.png',
      ),
      PostModel(
        profileName: 'Route',
        profileImage: 'assets/images/route.png',
        time: '10h',
        postImage: 'assets/images/post.png',
      ),
      PostModel(
        profileName: 'Route',
        profileImage: 'assets/images/route.png',
        time: '11h',
        postImage: 'assets/images/post.png',
      ),
      PostModel(
        profileName: 'Route',
        profileImage: 'assets/images/route.png',
        time: '12h',
        postImage: 'assets/images/post.png',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: const Text(
          'Facebook',
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: -1.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: Colors.black, size: 26),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black, size: 26),
            onPressed: () {},
          ),
          IconButton(
            icon: Image.asset(
              'assets/images/messanger.png',
              width: 26,
              height: 26,
              errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.message, color: Colors.black, size: 26),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            width: double.infinity,
            height: 50,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFF1877F2), width: 3),
                    ),
                  ),
                  child: Image.asset(
                    'assets/images/home.png',
                    width: 26,
                    height: 26,
                    color: const Color(0xFF1877F2),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Image.asset('assets/images/video.png', width: 26, height: 26),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Image.asset('assets/images/Store.png', width: 26, height: 26),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Image.asset('assets/images/profile.png', width: 26, height: 26),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Image.asset(
                    'assets/images/26. Notification.png',
                    width: 26,
                    height: 26,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundImage: const AssetImage('assets/images/wallpaperProfile.png'),
                    backgroundColor: Colors.grey[300],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: posts.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: AssetImage('assets/images/wallpaperProfile.png'),
                        backgroundColor: Colors.grey,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "What's in Your Mind?",
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.photo_library, color: Color(0xFF00C853), size: 28),
                    ],
                  ),
                ),
                const Divider(height: 1, thickness: 8, color: Color(0xFFF0F2F5)),
                SizedBox(
                  height: 220,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
                    children: [
                      _buildCreateStoryCard(),
                      const SizedBox(width: 8),
                      _buildStoryCard('assets/images/pic2.png'),
                      const SizedBox(width: 8),
                      _buildStoryCard('assets/images/pic3.png'),
                    ],
                  ),
                ),
                const Divider(height: 1, thickness: 8, color: Color(0xFFF0F2F5)),
              ],
            );
          }

          final post = posts[index - 1];
          return Column(
            children: [
              _buildPost(
                profileName: post.profileName,
                profileImage: post.profileImage,
                time: post.time,
                postImage: post.postImage,
              ),
              const Divider(height: 8, thickness: 8, color: Color(0xFFF0F2F5)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCreateStoryCard() {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 2, offset: const Offset(0, 2)),
        ],
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.asset(
              'assets/images/wallpaperProfile.png',
              fit: BoxFit.cover,
              height: 160,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: Colors.grey[300], height: 160),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 50,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
              ),
              child: const Center(
                child: Text(
                  'Create a\nStory',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          Positioned(
            top: 140,
            left: 35,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1877F2),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryCard(String imagePath) {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF1877F2), width: 3),
              ),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: AssetImage(imagePath),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPost({
    required String profileName,
    required String profileImage,
    required String time,
    required String postImage,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFF1877F2),
                backgroundImage: AssetImage(profileImage),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profileName,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Row(
                    children: [
                      Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      const SizedBox(width: 4),
                      const Icon(Icons.public, color: Colors.grey, size: 12),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              const Icon(Icons.more_horiz, color: Colors.black54),
            ],
          ),
        ),
        Image.asset(
          postImage,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Image.asset('assets/images/love.png', width: 24, height: 24),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {},
                    icon: Image.asset('assets/images/comment.png', width: 24, height: 24),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {},
                    icon: Image.asset('assets/images/share.png', width: 24, height: 24),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.bookmark_border, color: Colors.black87, size: 26),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}