import 'dart:convert';
import 'package:frontend/src/models/explore_post.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

class ApiService {
  final String _baseUrl = 'http://localhost:3000/api/explore';
  final _supabase = Supabase.instance.client;

  Future<void> startScraping(Map<String, dynamic> config) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/start'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(config),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to start scraping: ${response.body}');
    }
  }

  Future<void> stopScraping() async {
    final response = await http.post(Uri.parse('$_baseUrl/stop'));

    if (response.statusCode != 200) {
      throw Exception('Failed to stop scraping: ${response.body}');
    }
  }

  Stream<List<ExplorePost>> getPostsStream() {
    return _supabase
        .from('explore_posts')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .map((maps) => maps.map((map) => ExplorePost.fromJson(map)).toList());
  }
}

