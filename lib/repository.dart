import 'dart:convert';
import 'package:http/http.dart' as http;

import 'character_model.dart';

class CharacterRepository {
  Future<CharacterResponse> fetchCharacters([String? url]) async {
    final requestUrl = url ?? 'https://rickandmortyapi.com/api/character';
    final response = await http.get(Uri.parse(requestUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      final characters = (data['results'] as List)
          .map((json) => Character.fromJson(json))
          .toList();

      final nextPageUrl = data['info']['next'];

      return CharacterResponse(
        characters: characters,
        nextPageUrl: nextPageUrl,
      );
    } else {
      throw Exception('Ошибка при загрузке персонажей');
    }
  }
}
