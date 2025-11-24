import 'package:flutter/material.dart';
import 'package:jolly_podcast_app/models/episode.dart';
import 'package:jolly_podcast_app/models/podcast.dart';
import 'package:jolly_podcast_app/models/podcast_list_response.dart';
import 'package:jolly_podcast_app/services/api_service.dart';

class PodcastProvider extends ChangeNotifier {
  final ApiService apiService;
  PodcastProvider({required this.apiService});
  bool _isLoading = false;
  List<Podcast> _podcasts = [];
  List<Episode> _episodes = [];
  int _currentPage = 1;
  String? _error;
  bool get isLoading => _isLoading;
  get podcasts => _podcasts;
  get error => _error;
  get currentPage => _currentPage;
  get episodes => _episodes;

  Future<void> getPodcasts({int page = 1}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await apiService.getPodcasts(page: currentPage);
      PodcastListResponse res_data = PodcastListResponse.fromJson(res);
      _podcasts = res_data.podcasts;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<Episode>> getEpisodesByPodcastId(int podcastId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await apiService.getEpisodes(podcastId);

      // Parse response based on your API structure
      // Adjust this based on your actual API response format
      List<Episode> episodes = [];

      // if (res is List) {
      //   episodes = res.map((e) => Episode.fromJson(e)).toList();
      // } else
       if (res is Map && res['episodes'] != null) {
        episodes = (res['episodes'] as List)
            .map((e) => Episode.fromJson(e))
            .toList();
      }

      _episodes = episodes;
      _isLoading = false;
      notifyListeners();
      return episodes;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return [];
    }
  }

  Future<void> loadMore() async {
    await getPodcasts(page: _currentPage + 1);
  }
}
