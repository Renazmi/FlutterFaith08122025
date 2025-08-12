import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherData {
  final String cityName;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;
  final String sunrise;
  final String sunset;
  final String iconCode;
  final DateTime currentTime;

  WeatherData({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.sunrise,
    required this.sunset,
    required this.iconCode,
    required this.currentTime,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    try {
      final main = json['main'] as Map<String, dynamic>? ?? {};
      final weather = (json['weather'] as List<dynamic>? ?? []).isNotEmpty 
          ? json['weather'][0] as Map<String, dynamic> 
          : <String, dynamic>{};
      final wind = json['wind'] as Map<String, dynamic>? ?? {};
      final sys = json['sys'] as Map<String, dynamic>? ?? {};
      final currentTime = DateTime.fromMillisecondsSinceEpoch((json['dt'] as int? ?? 0) * 1000);
      
      // Convert sunrise and sunset times
      final sunriseTime = DateTime.fromMillisecondsSinceEpoch((sys['sunrise'] as int? ?? 0) * 1000);
      final sunsetTime = DateTime.fromMillisecondsSinceEpoch((sys['sunset'] as int? ?? 0) * 1000);
      
      String formatTime(DateTime time) {
        return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')} ${time.hour >= 12 ? 'PM' : 'AM'}';
      }

      return WeatherData(
        cityName: json['name'] as String? ?? 'Unknown',
        temperature: (main['temp'] as num? ?? 0).toDouble(),
        description: weather['description'] as String? ?? '',
        humidity: main['humidity'] as int? ?? 0,
        windSpeed: (wind['speed'] as num? ?? 0).toDouble(),
        sunrise: formatTime(sunriseTime),
        sunset: formatTime(sunsetTime),
        iconCode: weather['icon'] as String? ?? '01d',
        currentTime: currentTime,
      );
    } catch (e) {
      print('Error parsing weather data: $e');
      // Return default weather data if parsing fails
      return WeatherData(
        cityName: 'Unknown',
        temperature: 0.0,
        description: '',
        humidity: 0,
        windSpeed: 0.0,
        sunrise: '00:00 AM',
        sunset: '00:00 PM',
        iconCode: '01d',
        currentTime: DateTime.now(),
      );
    }
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  WeatherData? _weatherData;
  bool _isLoading = true;
  String _errorMessage = '';
  final String _apiKey = '24a0e0f0d9ed360dd4718781116021c2';
  String _city = 'Manila'; // Default city
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _fetchWeatherData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _fetchWeatherData([String? cityName]) async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    final cityToSearch = cityName ?? _city;

    try {
      // Try to fetch weather data
      final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$cityToSearch&appid=$_apiKey&units=metric'
      );

      print('Fetching weather data for $cityToSearch from: $url');

      final response = await http.get(url);

      print('Response status code: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        
        // Check if the response contains an error
        if (jsonData['cod'] != null && jsonData['cod'] != 200) {
          print('API returned error: ${jsonData['message']}');
          // Use mock data as fallback
          _setMockWeatherData(cityToSearch);
          return;
        }
        
        final weatherData = WeatherData.fromJson(jsonData);
        
        setState(() {
          _weatherData = weatherData;
          _city = cityToSearch;
          _isLoading = false;
        });
      } else {
        print('HTTP error: ${response.statusCode}');
        // Use mock data as fallback
        _setMockWeatherData(cityToSearch);
      }
    } catch (e) {
      print('Exception occurred: $e');
      // Use mock data as fallback
      _setMockWeatherData(cityToSearch);
    }
  }

  void _setMockWeatherData([String? cityName]) {
    setState(() {
      _weatherData = WeatherData(
        cityName: cityName ?? 'Manila',
        temperature: 31.0,
        description: 'Partly cloudy',
        humidity: 75,
        windSpeed: 11.0,
        sunrise: '05:30 AM',
        sunset: '06:30 PM',
        iconCode: '02d',
        currentTime: DateTime.now(),
      );
      _isLoading = false;
      _errorMessage = 'Using offline data - Check your internet connection';
    });
  }

  void _handleSearch() {
    final searchQuery = _searchController.text.trim();
    if (searchQuery.isNotEmpty) {
      setState(() {
        _isSearching = true;
      });
      _fetchWeatherData(searchQuery).then((_) {
        setState(() {
          _isSearching = false;
        });
      });
    }
  }

  void _handleRefresh() {
    if (!_isLoading) {
      _fetchWeatherData();
    }
  }

  String _getGreeting() {
    if (_weatherData == null) return 'GOODMORNING';
    
    final hour = _weatherData!.currentTime.hour;
    if (hour < 12) return 'GOODMORNING';
    if (hour < 17) return 'GOODAFTERNOON';
    return 'GOODEVENING';
  }

  String _formatTime() {
    if (_weatherData == null) return 'MONDAY 7:00 AM';
    
    final now = _weatherData!.currentTime;
    final days = ['MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY'];
    final dayName = days[now.weekday - 1];
    final time = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';
    
    return '$dayName $time';
  }

  Widget _buildWeatherIcon() {
    if (_weatherData == null) {
      return Container(
        width: 120,
        height: 120,
        child: Stack(
          children: [
            Positioned(
              top: 20,
              left: 10,
              child: Icon(
                Icons.cloud,
                size: 80,
                color: Colors.white,
              ),
            ),
            Positioned(
              top: 10,
              right: 15,
              child: Icon(
                Icons.wb_sunny,
                size: 60,
                color: Colors.yellow.shade600,
              ),
            ),
          ],
        ),
      );
    }

    // Determine weather icon based on icon code
    IconData iconData;
    Color iconColor;
    
    switch (_weatherData!.iconCode) {
      case '01d': // clear sky day
        iconData = Icons.wb_sunny;
        iconColor = Colors.yellow.shade600;
        break;
      case '01n': // clear sky night
        iconData = Icons.nightlight_round;
        iconColor = Colors.blue.shade300;
        break;
      case '02d': // few clouds day
      case '02n': // few clouds night
        iconData = Icons.cloud;
        iconColor = Colors.white;
        break;
      case '03d': // scattered clouds
      case '03n':
      case '04d': // broken clouds
      case '04n':
        iconData = Icons.cloud;
        iconColor = Colors.grey.shade400;
        break;
      case '09d': // shower rain
      case '09n':
      case '10d': // rain
      case '10n':
        iconData = Icons.grain;
        iconColor = Colors.blue.shade400;
        break;
      case '11d': // thunderstorm
      case '11n':
        iconData = Icons.flash_on;
        iconColor = Colors.yellow.shade600;
        break;
      case '13d': // snow
      case '13n':
        iconData = Icons.ac_unit;
        iconColor = Colors.white;
        break;
      case '50d': // mist
      case '50n':
        iconData = Icons.opacity;
        iconColor = Colors.grey.shade300;
        break;
      default:
        iconData = Icons.wb_sunny;
        iconColor = Colors.yellow.shade600;
    }

    return Container(
      width: 120,
      height: 120,
      child: Icon(
        iconData,
        size: 80,
        color: iconColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F4FD),
      body: SafeArea(
        child: Column(
          children: [
            // Top section with search bar, refresh button, and power icon
            Padding(
              padding: const EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0),
              child: Column(
                children: [
                  // Search bar
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search,
                          color: Colors.grey.shade500,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Search city...',
                              hintStyle: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade500,
                              ),
                              border: InputBorder.none,
                            ),
                            onSubmitted: (value) => _handleSearch(),
                            enabled: !_isLoading,
                          ),
                        ),
                        if (_isSearching)
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.grey.shade600),
                            ),
                          )
                        else if (_searchController.text.isNotEmpty)
                          IconButton(
                            onPressed: () {
                              _searchController.clear();
                            },
                            icon: Icon(
                              Icons.clear,
                              color: Colors.grey.shade500,
                              size: 20,
                            ),
                          ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // City name, time, and refresh button row
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _weatherData?.cityName ?? 'Manila',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _formatTime(),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.grey.shade300,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Refresh button
                      Container(
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: _isLoading ? null : () => _handleRefresh(),
                          icon: _isLoading
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.grey.shade600),
                                  ),
                                )
                              : Icon(
                                  Icons.refresh,
                                  color: Colors.grey.shade700,
                                  size: 20,
                                ),
                        ),
                      ),
                      // Power icon
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.power_settings_new,
                          color: Colors.grey.shade700,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Main weather section
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Show error message if using mock data
                          if (_errorMessage.isNotEmpty)
                            Container(
                              margin: const EdgeInsets.only(bottom: 20),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.orange.shade300),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    size: 16,
                                    color: Colors.orange.shade700,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      _errorMessage,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.orange.shade700,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: _fetchWeatherData,
                                    icon: Icon(
                                      Icons.refresh,
                                      size: 16,
                                      color: Colors.orange.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          
                          // Large weather icon
                          _buildWeatherIcon(),
                          
                          const SizedBox(height: 20),
                          
                          // Temperature
                          Text(
                            '${_weatherData?.temperature.round() ?? 31}° C',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                          
                          const SizedBox(height: 8),
                          
                          // Greeting
                          Text(
                            _getGreeting(),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              letterSpacing: 1.0,
                            ),
                          ),
                          
                          const SizedBox(height: 60),
                          
                          // Weather details
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // Sunrise
                              Column(
                                children: [
                                  Text(
                                    _weatherData?.sunrise ?? '5:30 AM',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Icon(
                                    Icons.wb_sunny,
                                    size: 24,
                                    color: Colors.black,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Sunrise',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              
                              // Wind
                              Column(
                                children: [
                                  Text(
                                    '${_weatherData?.windSpeed.round() ?? 11} km/h',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Icon(
                                    Icons.air,
                                    size: 24,
                                    color: Colors.black,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Wind',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
} 