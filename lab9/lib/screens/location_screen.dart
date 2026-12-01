import 'package:material_ui/material_ui.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:geolocator/geolocator.dart';

import '../components/weather_info.dart';
import '../location.dart';
import '../networking.dart';
import '../weather_model.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final TextEditingController cityController = TextEditingController();
  final LocationService locationService = LocationService();
  final NetworkHelper networkHelper = NetworkHelper();

  WeatherModel? weather;
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getWeatherByLocation();
    });
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  Future<void> getWeatherByLocation() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final Position position = await locationService.getCurrentLocation();
      final Map<String, dynamic> data = await networkHelper
          .getWeatherByPosition(position.latitude, position.longitude);
      final WeatherModel result = WeatherModel.fromJson(data);

      if (!mounted) return;
      setState(() {
        weather = result;
        cityController.text = result.cityName;
        isLoading = false;
        errorMessage = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        isLoading = false;
        errorMessage = error.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  Future<void> getWeatherByCity() async {
    final String city = cityController.text.trim();
    if (city.isEmpty) {
      setState(() {
        errorMessage = 'Vui lòng nhập tên thành phố.';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final Map<String, dynamic> data = await networkHelper.getWeatherByCity(
        city,
      );
      final WeatherModel result = WeatherModel.fromJson(data);

      if (!mounted) return;
      setState(() {
        weather = result;
        cityController.text = result.cityName;
        isLoading = false;
        errorMessage = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        isLoading = false;
        errorMessage = error.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  Future<void> openLocationSettingsIfNeeded() async {
    await locationService.openAppSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                minHeight: constraints.maxHeight > 32
                    ? constraints.maxHeight - 32
                    : 0,
                ),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFFE2E6EC)),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'Weather App',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF20242A),
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: cityController,
                              textInputAction: TextInputAction.search,
                              onSubmitted: (_) => getWeatherByCity(),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(
                                  Icons.search,
                                  color: Color(0xFF6F7A86),
                                ),
                                hintText: 'Enter city name (e.g....)',
                                hintStyle: const TextStyle(
                                  color: Color(0xFFA1A8AF),
                                ),
                                filled: true,
                                fillColor: const Color(0xFFF8FAFC),
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                  horizontal: 12,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFBFC7D0),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(
                                    color: Color(0xFF55A8F7),
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          SizedBox(
                            height: 48,
                            child: ElevatedButton.icon(
                              onPressed: isLoading ? null : getWeatherByCity,
                              icon: const Icon(Icons.search, size: 16),
                              label: const Text('Search'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF55A8F7),
                                foregroundColor: Colors.white,
                                disabledBackgroundColor: const Color(
                                  0xFFAFCDEA,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Use current location',
                            onPressed: isLoading ? null : getWeatherByLocation,
                            icon: const Icon(
                              Icons.my_location,
                              color: Color(0xFF55A8F7),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      if (isLoading)
                        const SizedBox(
                          height: 390,
                          child: Center(
                            child: SpinKitFadingCircle(
                              color: Color(0xFF55A8F7),
                              size: 54,
                            ),
                          ),
                        )
                      else if (errorMessage != null)
                        SizedBox(
                          height: 390,
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.cloud_off_rounded,
                                  size: 54,
                                  color: Color(0xFF55A8F7),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  errorMessage!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Color(0xFF5B6573),
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                TextButton(
                                  onPressed: openLocationSettingsIfNeeded,
                                  child: const Text('Mở cài đặt vị trí'),
                                ),
                              ],
                            ),
                          ),
                        )
                      else if (weather != null)
                        _WeatherContent(weather: weather!)
                      else
                        const SizedBox(
                          height: 390,
                          child: Center(
                            child: Text(
                              'Nhập thành phố hoặc dùng vị trí hiện tại.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF7A8491)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _WeatherContent extends StatelessWidget {
  const _WeatherContent({required this.weather});

  final WeatherModel weather;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: Color(0xFF55A8F7), size: 20),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                weather.cityName,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF20242A),
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        Text(
          DateTime.now().toString().substring(11, 16),
          style: const TextStyle(color: Color(0xFFA1A9B2), fontSize: 12),
        ),
        const SizedBox(height: 18),
        Icon(
          weather.getWeatherIcon(),
          size: 84,
          color: const Color(0xFF55A8F7),
        ),
        Text(
          weather.getFormattedDescription(),
          style: const TextStyle(
            color: Color(0xFF26364A),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '${weather.temperature.round()}°C',
          style: const TextStyle(
            color: Color(0xFF20242A),
            fontSize: 48,
            height: 1,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Feels like ${weather.feelsLike.round()}°C',
          style: const TextStyle(color: Color(0xFFABB3BC), fontSize: 12),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: WeatherStat(
                icon: Icons.water_drop,
                label: 'Humidity',
                value: '${weather.humidity}%',
              ),
            ),
            Expanded(
              child: WeatherStat(
                icon: Icons.air,
                label: 'Wind Speed',
                value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: WeatherStat(
                icon: Icons.thermostat,
                label: 'Weather',
                value: weather.weatherMain,
              ),
            ),
            Expanded(
              child: WeatherStat(
                icon: Icons.info_outline,
                label: 'Advice',
                value: weather.getMessage(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
