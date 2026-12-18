import 'dart:convert';
import 'package:final_project/model/data/players_data.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Read at build time: flutter run --dart-define=ALLSPORTS_API_KEY=your_key
const _apiKey = String.fromEnvironment('ALLSPORTS_API_KEY');

class PlayersRepo {
  Future<Players?> getTeamPlayers(int teamId) async {
    try {
      var response = await http.get(Uri.parse(
          "https://apiv2.allsportsapi.com/football/?&met=Players&teamId=$teamId&APIkey=$_apiKey"));

      var decodedResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        Players players = Players.fromJson(decodedResponse);
        return players;
      } else {
        return null;
      }
    } catch (error) {
      return null;
    }
  }
}
