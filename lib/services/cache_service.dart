import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/employee.dart';

class CacheService {
  static const String _employeesKey = 'cached_employees';
  static const String _dateKey = 'cache_date';

  Future<void> saveEmployees(List<Employee> employees) async {
    final prefs = await SharedPreferences.getInstance();
    final employeesJson = employees.map((e) => e.toJson()).toList();
    final encoded = jsonEncode(
      employeesJson,
    ); // Encode the list of employee maps to JSON string
    await prefs.setString(_employeesKey, encoded);
    await prefs.setString(_dateKey, DateTime.now().toIso8601String());
  }

  Future<List<Employee>> loadCachedEmployees() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = prefs.getString(_employeesKey);
    if (encoded == null) return [];
    final decoded =
        jsonDecode(encoded)
            as List<dynamic>; // Decode JSON string to list of dynamic (maps)
    return decoded
        .map((json) => Employee.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<DateTime?> getLastCacheDate() async {
    final prefs = await SharedPreferences.getInstance();
    final dateString = prefs.getString(_dateKey);
    return dateString != null ? DateTime.tryParse(dateString) : null;
  }

  Future<bool> hasCachedData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_employeesKey);
  }

  Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_employeesKey);
    await prefs.remove(_dateKey);
  }
}
