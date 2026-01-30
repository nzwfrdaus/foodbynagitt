import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/cart_item.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class OrderService {
  final _client = Supabase.instance.client;

  // Supabase config
  static const String _supabaseUrl = 'https://unwtszmfcrtdtmfvaqbb.supabase.co';
  static const String _supabaseKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVud3Rzem1mY3J0ZHRtZnZhcWJiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjkwODY2MjgsImV4cCI6MjA4NDY2MjYyOH0.78NSDj6JfgvqcFpQt6LaltSgvjp0Yn8SqEtjtGw8cP4';

  Future<void> createOrder({
    required String name,
    required int tableNumber,
    required int total,
    required List<CartItem> items,
  }) async {
    try {
      /// Validasi input
      if (items.isEmpty) {
        throw Exception('Tidak ada item dalam pesanan');
      }

      /// Try REST API approach with better headers
      final orderData = {
        'customer_name': name,
        'table_number': tableNumber,
        'total_price': total,
      };

      final headers = {
        'apikey': _supabaseKey,
        'Authorization': 'Bearer $_supabaseKey',
        'Content-Type': 'application/json',
        'Prefer': 'return=representation',
      };

      final orderResponse = await http
          .post(
            Uri.parse('$_supabaseUrl/rest/v1/orders?select=*'),
            headers: headers,
            body: jsonEncode(orderData),
          )
          .timeout(const Duration(seconds: 10));

      if (orderResponse.statusCode != 201 && orderResponse.statusCode != 200) {
        debugPrint(
            '❌ HTTP Error: ${orderResponse.statusCode} - ${orderResponse.body}');
        // Fallback to SDK method
        return _createOrderWithSDK(name, tableNumber, total, items);
      }

      final orderJson = jsonDecode(orderResponse.body);
      final orderId = orderJson is List ? orderJson[0]['id'] : orderJson['id'];

      /// INSERT ORDER ITEMS
      final orderItemsData = items
          .map((item) => {
                'order_id': orderId,
                'menu_id': item.menu.id,
                'menu_name': item.menu.name,
                'price': item.menu.price.toInt(),
                'quantity': item.quantity.toInt(),
                'subtotal': item.totalPrice.toInt(),
              })
          .toList();

      final itemsResponse = await http
          .post(
            Uri.parse('$_supabaseUrl/rest/v1/order_items?select=*'),
            headers: headers,
            body: jsonEncode(orderItemsData),
          )
          .timeout(const Duration(seconds: 10));

      if (itemsResponse.statusCode != 201 && itemsResponse.statusCode != 200) {
        debugPrint('⚠️ Items insert warning: ${itemsResponse.statusCode}');
        debugPrint('Response: ${itemsResponse.body}');
      }

      debugPrint('✅ Order created successfully with ID: $orderId');
    } catch (e, stackTrace) {
      debugPrint('❌ REST API failed, trying SDK method: $e');
      try {
        await _createOrderWithSDK(name, tableNumber, total, items);
      } catch (sdkError) {
        debugPrint('❌ ERROR CREATE ORDER: $sdkError');
        debugPrint('Stack trace: $stackTrace');
        rethrow;
      }
    }
  }

  Future<void> _createOrderWithSDK(
    String name,
    int tableNumber,
    int total,
    List<CartItem> items,
  ) async {
    /// INSERT ORDER
    final order = await _client
        .from('orders')
        .insert({
          'customer_name': name,
          'table_number': tableNumber,
          'total_price': total,
        })
        .select()
        .single();

    final orderId = order['id'];

    /// INSERT ORDER ITEMS
    final orderItemsData = items
        .map((item) => {
              'order_id': orderId,
              'menu_id': item.menu.id,
              'menu_name': item.menu.name,
              'price': item.menu.price.toInt(),
              'quantity': item.quantity.toInt(),
              'subtotal': item.totalPrice.toInt(),
            })
        .toList();

    await _client.from('order_items').insert(orderItemsData);

    debugPrint('✅ Order created successfully with ID: $orderId');
  }

  /// Get order history by customer name
  Future<List<Map<String, dynamic>>> getOrderHistory(
      String customerName) async {
    try {
      final orders = await _client
          .from('orders')
          .select()
          .eq('customer_name', customerName)
          .order('created_at', ascending: false);

      return List<Map<String, dynamic>>.from(orders);
    } catch (e) {
      debugPrint('❌ ERROR GET ORDER HISTORY: $e');
      return [];
    }
  }

  /// Get order details by order ID
  Future<Map<String, dynamic>?> getOrderDetails(int orderId) async {
    try {
      final order = await _client
          .from('orders')
          .select('*, order_items(*)')
          .eq('id', orderId)
          .single();

      return order;
    } catch (e) {
      debugPrint('❌ ERROR GET ORDER DETAILS: $e');
      return null;
    }
  }
}
