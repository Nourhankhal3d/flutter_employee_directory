import 'package:flutter/material.dart';
import '../models/employee.dart';
import '../services/employee_api_service.dart';
import '../services/cache_service.dart';
import '../utils/app_theme.dart';
import '../widgets/widgets.dart';
import 'employee_details_screen.dart';

class EmployeeListScreen extends StatefulWidget {
  @override
  _EmployeeListScreenState createState() => _EmployeeListScreenState();
}

class _EmployeeListScreenState extends State<EmployeeListScreen> {
  List<Employee> _employees = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isShowingCachedData = false;
  DateTime? _lastCacheDate;

  late EmployeeApiService _apiService;
  late CacheService _cacheService;

  @override
  void initState() {
    super.initState();
    _apiService = EmployeeApiService();
    _cacheService = CacheService();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // Load cached data first
    final cachedEmployees = await _cacheService.loadCachedEmployees();
    if (cachedEmployees.isNotEmpty) {
      final lastDate = await _cacheService.getLastCacheDate();
      setState(() {
        _employees = cachedEmployees;
        _isShowingCachedData = true;
        _lastCacheDate = lastDate;
      });
    }

    // Fetch fresh data from API
    try {
      final freshEmployees = await _apiService.fetchEmployees();
      await _cacheService.saveEmployees(freshEmployees);
      setState(() {
        _employees = freshEmployees;
        _isLoading = false;
        _isShowingCachedData = false;
      });
    } catch (e) {
      if (_employees.isEmpty) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      } else {
        // Keep showing cached data
        setState(() {
          _isLoading = false;
          _isShowingCachedData = true;
        });
      }
    }
  }

  void _onEmployeeTapped(Employee employee) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmployeeDetailsScreen(employee: employee),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Employee Directory'),
            Text(
              '${_employees.length} employees',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          if (_isLoading && _employees.isNotEmpty)
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          if (!_isLoading)
            IconButton(icon: Icon(Icons.refresh), onPressed: _loadData),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading && _employees.isEmpty) {
      return LoadingIndicator();
    }

    if (_errorMessage != null && _employees.isEmpty) {
      return ErrorDisplay(message: _errorMessage!, onRetry: _loadData);
    }

    return Column(
      children: [
        if (_isShowingCachedData && _lastCacheDate != null)
          Container(
            padding: EdgeInsets.all(8),
            color: Colors.yellow[100],
            child: Row(
              children: [
                Icon(Icons.storage),
                SizedBox(width: 8),
                Text('Last updated: ${_formatDate(_lastCacheDate!)}'),
              ],
            ),
          ),
        Expanded(
          child: ListView.builder(
            itemCount: _employees.length,
            itemBuilder: (context, index) {
              return EmployeeListTile(
                employee: _employees[index],
                onTap: () => _onEmployeeTapped(_employees[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
