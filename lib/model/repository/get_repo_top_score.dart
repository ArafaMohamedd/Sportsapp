import 'dart:convert';
import 'package:final_project/model/data/topScore_data.dart';
import 'package:http/http.dart' as http;

// Read at build time: flutter run --dart-define=ALLSPORTS_API_KEY=your_key
const _apiKey = String.fromEnvironment('ALLSPORTS_API_KEY');

class TopScorersRepo {
  Future<TopScorers?> getTopScorers(int leagueId) async {
    try {
      http.Response response = await http.get(Uri.parse(
          "https://apiv2.allsportsapi.com/football/?&met=Topscorers&leagueId=Topscorers&APIkey=$_apiKey&leagueId=$leagueId"));
      var decodedResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        TopScorers topScorers = TopScorers.fromJson(decodedResponse);
        return topScorers;
      } else {
        return null;
      }
    } catch (error) {
      return null;
    }
  }
}
