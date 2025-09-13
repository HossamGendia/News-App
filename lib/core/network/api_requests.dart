import 'package:http/http.dart' as http;

abstract class ApiRequests {

  getSources(String category) async{

    final response = await http.get(Uri.parse("https://newsapi.org/v2/top-headlines/sources?apiKey=API_KEY"));
  }

}