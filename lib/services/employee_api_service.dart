import 'package:dio/dio.dart';
import '../models/employee.dart';

class EmployeeApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummy.restapiexample.com/api/v1',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );

  Future<List<Employee>> fetchEmployees() async {
    try {
      final response = await _dio.get('/employees');
      // Check if response is successful
      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        // Extract the 'data' array from the response
        final employeesData = data['data'] as List<dynamic>;
        // Parse each item in the array to Employee object
        return employeesData
            .map((json) => Employee.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw 'Failed to fetch employees';
      }
    } on DioException catch (e) {
      String errorMessage;
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
          errorMessage =
              'Connection timed out. Please check your internet and try again.';
          break;
        case DioExceptionType.connectionError:
          errorMessage =
              'No internet connection. Showing cached data if available.';
          break;
        case DioExceptionType.badResponse:
          if (e.response?.statusCode == 429) {
            errorMessage =
                'Too many requests. Please wait a moment and try again.';
          } else {
            errorMessage =
                'Server error (${e.response?.statusCode}). Please try again later.';
          }
          break;
        default:
          errorMessage = 'Something went wrong. Please try again.';
      }
      throw errorMessage;
    }
  }
}
