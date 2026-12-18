import 'dart:convert';
import 'package:final_project/model/data/leagues_data.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Read at build time: flutter run --dart-define=ALLSPORTS_API_KEY_LEAGUES=your_key
const _apiKey = String.fromEnvironment('ALLSPORTS_API_KEY_LEAGUES');

class LeaguesRepo {
  Future<Leagues?> getAllLeagues(int countryId) async {
    try {
      var response = await http.get(Uri.parse(
          "https://apiv2.allsportsapi.com/football/?met=Leagues&countryId=$countryId&APIkey=$_apiKey"));
      var decodedResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        Leagues leagues = Leagues.fromJson(decodedResponse);
        return leagues;
      } else {
        return null;
      }
    } catch (error) {
      return null;
    }
  }
}
