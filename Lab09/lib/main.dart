// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'weather_service.dart';

Future<void> main() async {
  // isOptional: thiếu .env thì app vẫn mở và báo lỗi trên UI thay vì crash.
  await dotenv.load(isOptional: true);
  runApp(const ClimaApp());
}

class ClimaApp extends StatelessWidget {
  const ClimaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clima',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _cityController =
      TextEditingController(text: 'London');

  String _cityName = 'London'; // Thành phố mặc định
  String _temperature = '';
  String _weatherDescription = '';
  String _errorMessage = '';
  bool _isLoading = false;

  Future<void> _getWeather() async {
    final String city = _cityController.text.trim();
    if (city.isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _cityName = city;
    });

    try {
      final Map<String, dynamic> weatherData =
          await _weatherService.fetchWeather(city);
      if (!mounted) return;
      setState(() {
        _temperature = '${weatherData['main']['temp']}°C';
        _weatherDescription = weatherData['weather'][0]['description'];
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
        _temperature = '';
        _weatherDescription = '';
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _getWeather(); // Lấy dữ liệu thời tiết khi màn hình được tạo
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: <Widget>[
            Text(
              'City: $_cityName',
              style: const TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Text(
              'Temperature: $_temperature',
              style: const TextStyle(fontSize: 25.0),
            ),
            Text(
              'Condition: $_weatherDescription',
              style: const TextStyle(fontSize: 20.0),
            ),
            if (_isLoading) ...<Widget>[
              const SizedBox(height: 20.0),
              const CircularProgressIndicator(),
            ],
            if (_errorMessage.isNotEmpty) ...<Widget>[
              const SizedBox(height: 20.0),
              Text(
                _errorMessage,
                style: TextStyle(fontSize: 16.0, color: Colors.red.shade700),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 20.0),
            TextField(
              controller: _cityController,
              onSubmitted: (_) => _getWeather(),
              decoration: const InputDecoration(
                labelText: 'Enter City Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: _isLoading ? null : _getWeather,
              child: const Text('Get Weather'),
            ),
          ],
        ),
      ),
    );
  }
}
