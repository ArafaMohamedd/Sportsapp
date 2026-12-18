import 'dart:convert';
import 'package:final_project/model/data/country_data.dart';
import 'package:http/http.dart' as http;

// Read at build time: flutter run --dart-define=ALLSPORTS_API_KEY=your_key
const _apiKey = String.fromEnvironment('ALLSPORTS_API_KEY');

class GetNewsRepo {
  Future<Countries?> getCountry() async {
    try {
      var response = await http.get(
        Uri.parse(
            "https://apiv2.allsportsapi.com/football/?met=Countries&APIkey=$_apiKey"),
      );
      var decodedResponse = jsonDecode(response.body);
      if (response.statusCode == 200) {
        Countries myResponse = Countries.fromJson(decodedResponse);
        return myResponse;
      } else {
        return null;
      }
    } catch (error) {
      return null;
    }
  }
}
