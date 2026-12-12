import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/game.dart';

class GameApiService {
  static Future<List<Game>> fetchGames() async {
    final url = Uri.parse('https://www.freetogame.com/api/games');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Game.fromJson(e)).toList();
    } else {
      return [];
    }
  }
}
