
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:belajar/model/order_model.dart';

class OrderService {
  final String baseUrl = 'http://10.0.2.2:8000/api/orders';

  Future<List <OrderModel>> getHistory() async {
    final response = await http.get(Uri.parse('$baseUrl/history'));

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => OrderModel.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load order history');
    }
  }

  Future <bool> rateOrder(int id, int rating) async {
    final response = await http.post(
      Uri.parse('$baseUrl/$id/rate'),
      headers: {"Accept": "application/json"},
      body: {
        'rating': rating.toString(),
      },
    );

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
