import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:ui';

// Main entry point
void main() {
  runApp(const MaestroNetApp());
}

// App root with theme
class MaestroNetApp extends StatelessWidget {
  const MaestroNetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MaestroNet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A1420),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE6B835),
          secondary: Color(0xFFB8860B),
          surface: Color(0xFF162744),
          tertiary: Color(0xFFC0C0C0),
        ),
        fontFamily: 'Poppins',
      ),
      home: const MaestroNetHomePage(),
    );
  }
}

class MaestroNetHomePage extends StatefulWidget {
  const MaestroNetHomePage({super.key});

  @override
  State<MaestroNetHomePage> createState() => _MaestroNetHomePageState();
}

class _MaestroNetHomePageState extends State<MaestroNetHomePage> {
  // Dummy profile data
  final String profileName = 'Westlie R. Casuncad';
  final String profileUsername = '@MaestroWest';
  final String profileBio = 'Classical pianist & composer | Passionate about symphonic masterpieces & contemporary classical fusion 🎹';
  // Google Drive direct-view URL for profile image
  final String profileImageUrl = 'https://lh3.googleusercontent.com/a/ACg8ocKkfbrtQNKXSnAJcEMtNvyDd8tsaLHGyb_Bpcf9GaZ3PYq4pTLZ=s360-c-no';

  final int followers = 2850;
  final int following = 1240;
  final int posts = 145;

  // Stories
  final List<Map<String, String>> storyMusicians = [
    {
      'name': 'Beethoven',
      'initial': 'B',
      'imageUrl': 'https://encrypted-tbn0.gstatic.com/licensed-image?q=tbn:ANd9GcTxZRjIZcngy2UmbpqJcqUHYpvNcfOA96CoicjNWNpfyq-nQ4iRjKWfOzs7Hjb6OyDYbK1Ez7sAqjdzwew'
    },
    {
      'name': 'Mozart',
      'initial': 'M',
      'imageUrl': 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1e/Wolfgang-amadeus-mozart_1.jpg/960px-Wolfgang-amadeus-mozart_1.jpg'
    },
    {
      'name': 'Sarah Chen',
      'initial': 'S',
      'imageUrl': 'https://i.scdn.co/image/ab6761610000e5ebe844c0971e3b9ddab21ab6ba'
    },
    {
      'name': 'David Winter',
      'initial': 'D',
      'imageUrl': 'https://static01.nyt.com/images/2015/11/18/business/18INTERVIEW/18INTERVIEW-superJumbo.jpg'
    },
    {
      'name': 'Elena Dvorak',
      'initial': 'E',
      'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhdhFrFM6iUfDQpcrrMPZVaGfL0yQUOnnVHw&s'
    },
    {
      'name': 'Nicholas Bach',
      'initial': 'N',
      'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRV4_dOtZDPreL2GAmw20OAfL9M5eiTuFfNXQ&s'
    },
  ];

  // Feed posts (some images from Unsplash, one uses Drive direct URL)
  final List<Map<String, String>> feedPosts = [
    {
      'username': 'Victoria Tchaikovsky',
      'userhandle': '@VictoriaTchaikovsky',
      'avatarUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcjMr1m57uw09DNnLlMvHZBYQV4cRhMZgU0Q&s',
      'imageUrl': 'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=600',
      'caption': 'Just finished rehearsing Bach\'s Goldberg Variations. The complexity at elegance ng composition ay walang kapantay! ✨ #Bach #Goldberg #ClassicalMusic #PianoMastery',
      'timePosted': '2 hours ago',
      'likes': '2,430',
      'comments': '156',
    },
    {
      'username': 'Westlie R. Casuncad',
      'userhandle': '@MaestroCasuncad',
      'avatarUrl': 'https://lh3.googleusercontent.com/a/ACg8ocKkfbrtQNKXSnAJcEMtNvyDd8tsaLHGyb_Bpcf9GaZ3PYq4pTLZ=s360-c-no',
      'imageUrl': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNtMGl8DBcBkp0cSaJHK11X8Ce1NX3vbsObA&s',
      'caption': 'Performed Chopin\'s Nocturne No. 2 sa concert last night. Ang bawat nota ay isang journey sa emosyon at artistry. Salamat sa lahat ng dumalo! 🎹 #Chopin #Nocturne #LivePerformance #ClassicalPianoMusic',
      'timePosted': '4 hours ago',
      'likes': '12,430',
      'comments': '892',
    },
    {
      'username': 'Maria Clara Santos',
      'userhandle': '@MariaStrings',
      'avatarUrl': 'data:image/jpeg;base64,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',
      'imageUrl': 'data:image/jpeg;base64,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',
      'caption': 'Violin masterclass with my students today. Nakita ko kung paano sila bumangat habang itinuro ko ang proper technique at musicality. Ito ang true joy ng pagiging music educator! 🎻 #ViolinMastery #MusicTeacher #ChamberMusic',
      'timePosted': '6 hours ago',
      'likes': '8,920',
      'comments': '445',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1420),
      body: CustomScrollView(
        slivers: [
          // Modern Header with Glassmorphism
          SliverAppBar(
            pinned: true,
            expandedHeight: 75,
            backgroundColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1420).withOpacity(0.7),
                  border: Border(
                    bottom: BorderSide(
                      color: const Color(0xFFE6B835).withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                ),
                child: ClipRRect(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFFE6B835), Color(0xFFFAD7A0)],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(Icons.music_note, color: Color(0xFF0A1420), size: 28),
                              ),
                              const SizedBox(width: 16),
                              const Text(
                                'MaestroNet',
                                style: TextStyle(
                                  fontFamily: 'serif',
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFE6B835),
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              _buildHeaderIconStatic(Icons.home, isActive: true),
                              const SizedBox(width: 12),
                              _buildHeaderIconStatic(Icons.search),
                              const SizedBox(width: 12),
                              _buildHeaderIconStatic(Icons.add_circle_outline),
                              const SizedBox(width: 12),
                              _buildHeaderIconStatic(Icons.favorite_border),
                              const SizedBox(width: 12),
                              _buildHeaderIconStatic(Icons.person_outline),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Modern Profile Card
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF1A3A52).withOpacity(0.6),
                          const Color(0xFF0F2235).withOpacity(0.6),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(
                        color: const Color(0xFFE6B835).withOpacity(0.2),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFE6B835).withOpacity(0.08),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Profile image with modern frame
                            Container(
                              width: 110,
                              height: 110,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFE6B835), Color(0xFFFAD7A0)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFE6B835).withOpacity(0.3),
                                    blurRadius: 20,
                                    spreadRadius: 3,
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(3),
                                child: ClipOval(
                                  child: Image.network(
                                    profileImageUrl,
                                    fit: BoxFit.cover,
                                    loadingBuilder: (context, child, loadingProgress) {
                                      if (loadingProgress == null) return child;
                                      return Container(
                                        color: const Color(0xFF0A1420),
                                        child: const Center(
                                          child: CircularProgressIndicator(
                                            color: Color(0xFFE6B835),
                                            strokeWidth: 2,
                                          ),
                                        ),
                                      );
                                    },
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: const Color(0xFFE6B835).withOpacity(0.15),
                                        child: Center(
                                          child: Text(
                                            _avatarInitials(profileName),
                                            style: const TextStyle(
                                              fontSize: 32,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF0A1420),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 28),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profileName,
                                    style: const TextStyle(
                                      fontFamily: 'serif',
                                      fontSize: 24,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE6B835).withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(
                                        color: const Color(0xFFE6B835).withOpacity(0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      profileUsername,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFFE6B835),
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.2,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    profileBio,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFFB0B8C4),
                                      height: 1.5,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        // Stats row with modern design
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _statColumnModern(
                              number: followers.toString(),
                              label: 'Followers',
                            ),
                            Container(
                              width: 1,
                              height: 60,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    const Color(0xFFE6B835).withOpacity(0.3),
                                    const Color(0xFFE6B835).withOpacity(0),
                                  ],
                                ),
                              ),
                            ),
                            _statColumnModern(
                              number: following.toString(),
                              label: 'Following',
                            ),
                            Container(
                              width: 1,
                              height: 60,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    const Color(0xFFE6B835).withOpacity(0.3),
                                    const Color(0xFFE6B835).withOpacity(0),
                                  ],
                                ),
                              ),
                            ),
                            _statColumnModern(
                              number: posts.toString(),
                              label: 'Posts',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Modern Stories Section
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6B835).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFE6B835).withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Color(0xFFE6B835),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        'Stories',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: storyMusicians.length,
                      itemBuilder: (context, index) {
                        final m = storyMusicians[index];
                        return _storyAvatarModern(
                          musicianName: m['name']!,
                          initial: m['initial']!,
                          index: index,
                          imageUrl: m['imageUrl'],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Feed title with modern design
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.only(left: 20, right: 20, top: 28, bottom: 20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6B835).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: const Color(0xFFE6B835).withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.dynamic_feed,
                      color: Color(0xFFE6B835),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    'Feed',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Feed posts
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final post = feedPosts[index];
              return _postCard(
                username: post['username']!,
                userhandle: post['userhandle']!,
                imageUrl: post['imageUrl']!,
                avatarUrl: post['avatarUrl'],
                caption: post['caption']!,
                timePosted: post['timePosted']!,
                likeCount: post['likes']!,
                commentCount: post['comments']!,
              );
            }, childCount: feedPosts.length),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }

  // Helper to create initials from a full name (up to 3 letters)
  String _avatarInitials(String name) {
    final parts = name.trim().split(RegExp('\s+'));
    final initials = parts.map((p) => p.isNotEmpty ? p[0] : '').take(3).join();
    return initials.toUpperCase();
  }

  // Modern header icon builder with glassmorphism
  static Widget _buildHeaderIconStatic(IconData icon, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFE6B835).withOpacity(0.15)
            : const Color(0xFFE6B835).withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive
              ? const Color(0xFFE6B835).withOpacity(0.4)
              : const Color(0xFFE6B835).withOpacity(0.15),
          width: 1.2,
        ),
      ),
      child: Icon(
        icon,
        color: isActive ? const Color(0xFFE6B835) : Colors.grey[400],
        size: 22,
      ),
    );
  }

  // Modern stat column widget
  Widget _statColumnModern({required String number, required String label}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFFE6B835),
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFFB0B8C4),
            fontWeight: FontWeight.w500,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }

  // Story avatar widget - Modern version with improved design
  Widget _storyAvatarModern({
    required String musicianName,
    required String initial,
    required int index,
    String? imageUrl,
  }) {
    final avatarGradients = [
      [const Color(0xFFE6B835), const Color(0xFFFAD7A0)],
      [const Color(0xFF8B3A3A), const Color(0xFFC17A7A)],
      [const Color(0xFF2E5090), const Color(0xFF5D7B99)],
      [const Color(0xFFC0C0C0), const Color(0xFFE8E8E8)],
      [const Color(0xFF5D4E37), const Color(0xFF8B6F47)],
      [const Color(0xFF1A4D6D), const Color(0xFF2E7BA4)],
    ];

    return Container(
      margin: const EdgeInsets.only(right: 18),
      child: Column(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: avatarGradients[index % avatarGradients.length],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE6B835).withOpacity(0.25),
                  blurRadius: 18,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(2.5),
              child: ClipOval(
                child: imageUrl != null
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        width: 88,
                        height: 88,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors:
                                    avatarGradients[index % avatarGradients.length],
                              ),
                            ),
                            child: Center(
                              child: Text(
                                initial,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A1420),
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    : Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: avatarGradients[index % avatarGradients.length],
                          ),
                        ),
                        child: Center(
                          child: Text(
                            initial,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0A1420),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: 100,
            child: Text(
              musicianName,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFFB0B8C4),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  // Modern Post Card with Glassmorphism
  Widget _postCard({
    required String username,
    required String userhandle,
    required String imageUrl,
    required String caption,
    required String timePosted,
    required String likeCount,
    required String commentCount,
    String? avatarUrl,
  }) {
    final avatarInitial = username.isNotEmpty ? username[0].toUpperCase() : 'U';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF1A3A52).withOpacity(0.5),
                  const Color(0xFF0F2235).withOpacity(0.5),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFFE6B835).withOpacity(0.15),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Post header
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      // Avatar
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [Color(0xFFE6B835), Color(0xFFFAD7A0)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFE6B835).withOpacity(0.2),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2),
                          child: ClipOval(
                            child: avatarUrl != null
                                ? (avatarUrl.startsWith('data:')
                                    ? Image.memory(
                                        base64Decode(avatarUrl.split(',')[1]),
                                        fit: BoxFit.cover,
                                        width: 52,
                                        height: 52,
                                      )
                                    : Image.network(
                                        avatarUrl,
                                        fit: BoxFit.cover,
                                        width: 52,
                                        height: 52,
                                        errorBuilder: (context, error, stackTrace) =>
                                            Container(
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: LinearGradient(
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                              colors: [
                                                Color(0xFFE6B835),
                                                Color(0xFFC0C0C0),
                                              ],
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              avatarInitial,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF0A1420),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ))
                                : Container(
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFFE6B835),
                                          Color(0xFFC0C0C0),
                                        ],
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        avatarInitial,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF0A1420),
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              username,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                                letterSpacing: 0.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$userhandle • $timePosted',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFFB0B8C4),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6B835).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFFE6B835).withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.more_horiz,
                          color: Colors.grey[400],
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                // Image with overlay effect
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(),
                  child: Stack(
                    children: [
                      Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 300,
                        errorBuilder: (context, error, stackTrace) => Container(
                          height: 300,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                const Color(0xFF2D1810).withOpacity(0.6),
                                const Color(0xFF1A1810).withOpacity(0.6),
                              ],
                            ),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.music_note,
                              size: 64,
                              color: Color(0xFFE6B835),
                            ),
                          ),
                        ),
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            height: 300,
                            color: const Color(0xFF0A1420),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFFE6B835),
                                strokeWidth: 2,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                // Post actions
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _postActionModern(
                            icon: Icons.favorite_border,
                            label: likeCount,
                          ),
                          const SizedBox(width: 20),
                          _postActionModern(
                            icon: Icons.chat_bubble_outline,
                            label: commentCount,
                          ),
                          const SizedBox(width: 20),
                          _postActionModern(
                            icon: Icons.share_outlined,
                            label: 'Share',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        caption,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFFD0D8E0),
                          height: 1.6,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Modern post action widget
  Widget _postActionModern({required IconData icon, required String label}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFE6B835).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFE6B835).withOpacity(0.15),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            color: Color.lerp(
              const Color(0xFFE6B835),
              Colors.grey[400],
              0.5,
            ),
            size: 18,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFFB0B8C4),
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}
