import 'package:flutter/material.dart';
import '../models/episode.dart';
import '../services/api_service.dart';

class EpisodeProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Episode> _episodes = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String? _error;

  List<Episode> get episodes => _episodes;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get error => _error;

  Future<void> fetchEpisodes(String token, int podcastId, {bool loadMore = false}) async {
    if (_isLoading) return;
    
    _isLoading = true;
    _error = null;
    
    if (!loadMore) {
      _episodes.clear();
      _currentPage = 1;
    }
    
    notifyListeners();

    try {
      final result = await _apiService.getEpisodes(
        token, 
        podcastId,
        page: loadMore ? _currentPage + 1 : _currentPage
      );
      
      if (loadMore) {
        _episodes.addAll(result['episodes']);
        _currentPage++;
      } else {
        _episodes = result['episodes'];
      }
      
      _hasMore = result['hasMore'];
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
