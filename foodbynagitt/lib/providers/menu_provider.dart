import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/menu_model.dart';

final menuProvider = FutureProvider<List<MenuModel>>((ref) async {
  final response =
      await Supabase.instance.client.from('menus').select().order('id');

  return (response as List).map((e) => MenuModel.fromJson(e)).toList();
});
