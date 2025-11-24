import 'package:flutter/material.dart';
import 'package:jolly_podcast_app/models/episode.dart';
import 'package:jolly_podcast_app/models/podcast.dart';
import 'package:jolly_podcast_app/providers/player_provider.dart';
import 'package:jolly_podcast_app/themes/jolly_theme.dart';
import 'package:provider/provider.dart';

class PodcastPlayerScreen extends StatefulWidget {
  const PodcastPlayerScreen({
    super.key,
    required this.podcast,
    required this.episode,
  });
  final Podcast podcast;
  final Episode episode;

  @override
  State<PodcastPlayerScreen> createState() => _PodcastPlayerScreenState();
}

class _PodcastPlayerScreenState extends State<PodcastPlayerScreen> {
  bool isSaved = false;

  String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return duration.inHours > 0
        ? '$hours:$minutes:$seconds'
        : '$minutes:$seconds';
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PlayerProvider>(
        context,
        listen: false,
      ).playEpisode(widget.episode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background/gradient-bg.jpg'),
            fit: BoxFit.fitHeight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildCollapseButton(),
                SizedBox(height: 24),
                _buildPodcastCover(widget.podcast.imageUrl ?? ''),
                SizedBox(height: 24),
                _buildPodcastInfo(
                  title: widget.episode.title ?? '',
                  description: widget.episode.description ?? '',
                ),
                SizedBox(height: 24),
                _buildProgressBar(),
                SizedBox(height: 24),
                _buildPlayerControls(),
                SizedBox(height: 24),
                _buildActionButtons(widget.episode.id!),
                SizedBox(height: 16),
                _buildSecondaryButtons(widget.episode.id!),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCollapseButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Align(
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white24),
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Icon(Icons.expand_more, color: Colors.white, size: 20),
          ),
        ),
      ),
    );
  }

  Widget _buildPodcastCover(String coverImg) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        height: 280,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: NetworkImage(coverImg),
            fit: BoxFit.cover,
            onError: (exception, stackTrace) {},
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: coverImg.isEmpty
            ? Center(
                child: Icon(
                  Icons.image_not_supported,
                  color: Colors.white,
                  size: 50,
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildPodcastInfo({String description = "", String title = ""}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 2,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Consumer<PlayerProvider>(
      builder: (context, playerProvider, child) {
        final position = playerProvider.position as Duration;
        final duration = playerProvider.duration as Duration;
        final durationInSeconds = duration.inSeconds.toDouble();
        final positionInSeconds = position.inSeconds.toDouble();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              GestureDetector(
                onHorizontalDragEnd: (details) {
                 //TODO: Handle drag to seek
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: durationInSeconds > 0
                        ? (positionInSeconds / durationInSeconds).clamp(0, 1)
                        : 0,
                    minHeight: 6,
                    backgroundColor: const Color.fromARGB(99, 0, 0, 0),
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    formatTime(position),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    formatTime(duration),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPlayerControls() {
    return Consumer<PlayerProvider>(
      builder: (context, playerProvider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Skip Back 10
              GestureDetector(
                onTap: () {
                  final newPosition = playerProvider.position.inSeconds - 10;
                  playerProvider.seek(
                    Duration(seconds: newPosition.clamp(0, 10000)),
                  );
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white24),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.replay_10,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
              
              GestureDetector(
                onTap: () {
                  final newPosition = playerProvider.position.inSeconds - 15;
                  playerProvider.seek(
                    Duration(seconds: newPosition.clamp(0, 10000)),
                  );
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white24),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Center(
                      child: Text(
                        "-15",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              
              GestureDetector(
                onTap: () {
                  if (playerProvider.isPlaying) {
                    playerProvider.pause();
                  } else {
                    playerProvider.resume();
                  }
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Icon(
                      playerProvider.isPlaying ? Icons.pause : Icons.play_arrow,
                      color: JollyTheme.backgroundGreen,
                      size: 28,
                    ),
                  ),
                ),
              ),
              // Skip Forward 15
              GestureDetector(
                onTap: () {
                  final maxDuration = playerProvider.duration.inSeconds
                      .toDouble();
                  final newPosition = playerProvider.position.inSeconds + 15;
                  playerProvider.seek(
                    Duration(
                      seconds: newPosition.clamp(0, maxDuration).toInt(),
                    ),
                  );
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white24),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Center(
                      child: Text(
                        "+15",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Skip Forward 10
              GestureDetector(
                onTap: () {
                  final maxDuration = playerProvider.duration.inSeconds
                      .toDouble();
                  final newPosition = playerProvider.position.inSeconds + 10;
                  playerProvider.seek(
                    Duration(
                      seconds: newPosition.clamp(0, maxDuration).toInt(),
                    ),
                  );
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white24),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.forward_10,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButtons(int episodeId) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildActionButton(
            icon: Icons.add_circle_outline,
            label: "Add to queue",
            onTap: () {
              //TODO Add to queue
            },
          ),
          _buildActionButton(
            icon: isSaved ? Icons.favorite : Icons.favorite_border,
            label: "Save",
            onTap: () {
              setState(() {
                isSaved = !isSaved;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isSaved ? "Episode saved" : "Episode removed"),
                ),
              );
            },
            isFilled: isSaved,
          ),
          _buildActionButton(
            icon: Icons.share,
            label: "Share episode",
            onTap: () {
             // TODO share functionality
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isFilled = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white24),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isFilled ? Colors.red : Colors.white, size: 20),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSecondaryButtons(int episodeId) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                _showPlaylistDialog(episodeId);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white24),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.add, color: Colors.white, size: 18),
                    SizedBox(width: 6),
                    Text(
                      "Add to playlist",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: GestureDetector(
              onTap: () {
                // Navigate to episode page
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white24),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Go to episode page",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(width: 6),
                    Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showPlaylistDialog(int episodeId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add to Playlist"),
        content: Text("Select a playlist or create a new one"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
