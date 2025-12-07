import 'dart:convert';

import 'package:http/http.dart' as http;
//Classe pour les services API
class Apiservices{
	static dynamic getData(String url) async{
		try {
			var apichaine = "https://jsonplaceholder.typicode.com/users"; //pas besoin vu que la ligne juste ne bas le recup avec le truc url
			var response = await http.get(Uri.parse(url));//parse prend la valeur avant le .com et le separe de la partie apres .com
			
			if(response.statusCode == 200){
				var value = jsonDecode(response.body);
				return value;
			}else{
				throw("Code :{response.statusCode} Raison : ${response.reasonPhrase}");
			}
	
		}catch(e, stackTrace){
			print("$e $stackTrace");
		}	
	}
}
