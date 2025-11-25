import 'package:flutter/material.dart';
import '../models/podcast.dart';
import '../services/api_service.dart';

enum SortOrder { ascending, descending }

class PodcastProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Podcast> _podcasts = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String _currentQuery = 'a';
  SortOrder _sortOrder = SortOrder.ascending;
  String? _error;

  List<Podcast> get podcasts => _podcasts;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  SortOrder get sortOrder => _sortOrder;
  String? get error => _error;

  void toggleSortOrder() {
    _sortOrder = _sortOrder == SortOrder.ascending ? SortOrder.descending : SortOrder.ascending;
    _sortPodcasts();
    notifyListeners();
  }

  void _sortPodcasts() {
    _podcasts.sort((a, b) {
      final titleA = a.title ?? '';
      final titleB = b.title ?? '';
      return _sortOrder == SortOrder.ascending 
          ? titleA.compareTo(titleB)
          : titleB.compareTo(titleA);
    });
  }

  Future<void> searchPodcasts(String token, {String? query, bool loadMore = false}) async {
    if (_isLoading) return;
    
    _isLoading = true;
    _error = null;
    
    if (query != null && query != _currentQuery) {
      _currentQuery = query;
      _podcasts.clear();
      _currentPage = 1;
      _hasMore = true;
    }
    
    if (!loadMore) {
      _podcasts.clear();
      _currentPage = 1;
    }
    
    notifyListeners();

    try {
      final result = await _apiService.searchPodcasts(
        token, 
        query: _currentQuery, 
        page: loadMore ? _currentPage + 1 : _currentPage
      );
      
      if (loadMore) {
        _podcasts.addAll(result['podcasts']);
        _currentPage++;
      } else {
        _podcasts = result['podcasts'];
      }
      
      _sortPodcasts();
      _hasMore = result['hasMore'];
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
