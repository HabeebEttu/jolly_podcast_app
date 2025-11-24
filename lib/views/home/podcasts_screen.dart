import 'package:flutter/material.dart';
import 'package:jolly_podcast_app/models/episode.dart';
import 'package:jolly_podcast_app/models/podcast.dart';
import 'package:jolly_podcast_app/providers/podcast_provider.dart';
import 'package:jolly_podcast_app/views/player/podcast_player_screen.dart';
import 'package:jolly_podcast_app/themes/jolly_theme.dart';
import 'package:jolly_podcast_app/views/player/podcasts_details_screen.dart';
import 'package:provider/provider.dart';

class PodcastsScreen extends StatefulWidget {
  const PodcastsScreen({super.key});

  @override
  State<PodcastsScreen> createState() => _PodcastsScreenState();
}

class _PodcastsScreenState extends State<PodcastsScreen> {
  int _selectedBottomNav = 0;
  String _sortBy = "Ascending";
  Set<int> _followedPodcasts = {};
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PodcastProvider>(context, listen: false).getPodcasts();
    });
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      Provider.of<PodcastProvider>(context, listen: false).loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1B14),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            // Go Back Button
            _buildGoBackButton(),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Jolly Section
                    _buildTopJollySection(),
                    // Podcast Grid
                    _buildPodcastGrid(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Image.asset("assets/images/logo.png", height: 28),
          // Right Icons
          Row(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.lock_outline,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.search, color: Colors.white, size: 24),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGoBackButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.arrow_back, color: Colors.white, size: 16),
              SizedBox(width: 4),
              Text(
                "Go back",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopJollySection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Top Jolly",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Top 50 jolly podcasts",
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  _showSortBottomSheet();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white24),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.sort, color: Colors.white, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        "Sort by $_sortBy",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A3A2E),
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Sort By",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              title: const Text(
                "Ascending",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                setState(() => _sortBy = "Ascending");
                Navigator.pop(context);
              },
              selected: _sortBy == "Ascending",
              selectedTileColor: Colors.white24,
            ),
            ListTile(
              title: const Text(
                "Descending",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                setState(() => _sortBy = "Descending");
                Navigator.pop(context);
              },
              selected: _sortBy == "Descending",
              selectedTileColor: Colors.white24,
            ),
            ListTile(
              title: const Text(
                "Most Popular",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                setState(() => _sortBy = "Most Popular");
                Navigator.pop(context);
              },
              selected: _sortBy == "Most Popular",
              selectedTileColor: Colors.white24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPodcastGrid() {
    return Consumer<PodcastProvider>(
      builder: (context, podcastProvider, _) {
        if (podcastProvider.isLoading && podcastProvider.podcasts.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: CircularProgressIndicator(color: JollyTheme.primaryGreen),
            ),
          );
        }

        if (podcastProvider.error != null && podcastProvider.podcasts.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                Text(
                  "Error: ${podcastProvider.error}",
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    podcastProvider.getPodcasts();
                  },
                  child: const Text("Retry"),
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
            ),
            itemCount: podcastProvider.podcasts.length,
            itemBuilder: (context, index) {
              return _buildPodcastCard(podcastProvider.podcasts[index], index);
            },
          ),
        );
      },
    );
  }

  Widget _buildPodcastCard(Podcast podcast, int index) {
    bool isFollowed = _followedPodcasts.contains(index);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            // Podcast Image
            GestureDetector(
              onTap: () {
                _navigateToPodcastPlayer(podcast);
              },
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(podcast.imageUrl ?? ''),
                    fit: BoxFit.cover,
                    onError: (exception, stackTrace) {},
                  ),
                ),
                child: (podcast.imageUrl ?? '').isEmpty
                    ? Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.white,
                          size: 40,
                        ),
                      )
                    : null,
              ),
            ),
            // Play Button
            Positioned(
              bottom: 8,
              right: 8,
              child: GestureDetector(
                onTap: () {
                  _navigateToPodcastPlayer(podcast);
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Color(0xFF0D1B14),
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Title
        Text(
          podcast.name ?? 'Podcast',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        // Creator
        Text(
          "by Unknown",
          style: const TextStyle(color: Colors.grey, fontSize: 12),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        // Follow Button and Episode Count
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    if (isFollowed) {
                      _followedPodcasts.remove(index);
                    } else {
                      _followedPodcasts.add(index);
                    }
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: isFollowed
                        ? JollyTheme.primaryGreen
                        : Colors.transparent,
                    border: Border.all(
                      color: isFollowed ? Colors.transparent : Colors.white24,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text(
                      isFollowed ? "Following" : "Follow",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white24),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.add, color: Colors.white, size: 14),
                  const SizedBox(width: 2),
                  Text(
                    "${podcast.episodeCount ?? 0}",
                    style: const TextStyle(color: Colors.white, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
  void _navigateToPodcastPlayer(Podcast podcast) async {
    if (podcast.id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Invalid podcast"),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(
        child: CircularProgressIndicator(color: JollyTheme.primaryGreen),
      ),
    );

    try {
      // Fetch episodes using the provider
      final episodes = await Provider.of<PodcastProvider>(
        context,
        listen: false,
      ).getEpisodesByPodcastId(podcast.id!);

      // Close loading dialog
      Navigator.pop(context);

      if (episodes.isNotEmpty) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                PodcastDetailScreen(podcast: podcast,),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("No episodes available for this podcast"),
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      // Close loading dialog
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error loading episodes: $e"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white12)),
      ),
      child: BottomNavigationBar(
        backgroundColor: const Color(0xFF0D1B14),
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedBottomNav,
        onTap: (index) {
          setState(() {
            _selectedBottomNav = index;
          });
          // Navigate based on index
          switch (index) {
            case 0:
              // Already on Discover
              break;
            case 1:
              // Navigate to Home
              Navigator.pushNamed(context, '/home');
              break;
            case 2:
              // Navigate to Favorites
              Navigator.pushNamed(context, '/favorites');
              break;
            case 3:
              // Navigate to Profile
              Navigator.pushNamed(context, '/profile');
              break;
          }
        },
        selectedItemColor: JollyTheme.primaryGreen,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.compass_calibration),
            label: "Discover",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
