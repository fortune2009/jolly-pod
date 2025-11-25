import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/podcast.dart';
import '../models/episode.dart';

class ApiService {
  static const String baseUrl = 'https://api.jollypodcast.net/api';
  
  Future<User> login(String phone, String password) async {
    final url = '$baseUrl/auth/login';
    final body = {'phone_number': phone, 'password': password};
    
    print('🚀 API CALL: POST $url');
    print('📤 REQUEST BODY: ${jsonEncode(body)}');
    
    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    print('📥 RESPONSE STATUS: ${response.statusCode}');
    print('📥 RESPONSE BODY: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return User.fromJson(data);
    } else {
      throw Exception('Login failed');
    }
  }

  Future<Map<String, dynamic>> searchPodcasts(String token, {String query = 'all', int page = 1, int perPage = 15}) async {
    final url = '$baseUrl/podcasts/search?q=$query&page=$page&per_page=$perPage';

    print('🚀 API CALL: GET $url');
    print('📤 HEADERS: Authorization: Bearer $token');
    
    final response = await http.get(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $token'},
    );

    print('📥 RESPONSE STATUS: ${response.statusCode}');
    print('📥 RESPONSE BODY: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final paginationData = data['data']['data'];
      
      return {
        'podcasts': (paginationData['data'] as List).map((json) => Podcast.fromJson(json)).toList(),
        'hasMore': paginationData['current_page'] < paginationData['last_page'],
        'currentPage': paginationData['current_page'],
      };
    } else {
      throw Exception('Failed to fetch podcasts');
    }
  }

  Future<Map<String, dynamic>> getEpisodes(String token, int podcastId, {int page = 1, int perPage = 15}) async {
    final url = '$baseUrl/podcasts/$podcastId/episodes?page=$page&per_page=$perPage';
    
    print('🚀 API CALL: GET $url');
    print('📤 HEADERS: Authorization: Bearer $token');
    
    final response = await http.get(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $token'},
    );

    print('📥 RESPONSE STATUS: ${response.statusCode}');
    print('📥 RESPONSE BODY: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final paginationData = data['data']['data'];
      
      return {
        'episodes': (paginationData['data'] as List).map((json) => Episode.fromJson(json)).toList(),
        'hasMore': paginationData['current_page'] < paginationData['last_page'],
        'currentPage': paginationData['current_page'],
      };
    } else {
      throw Exception('Failed to fetch episodes');
    }
  }
}
