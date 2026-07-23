import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_test_app/app/di/injection.dart';
import 'package:weather_test_app/features/weather/domain/entities/weather.dart';
import 'package:weather_test_app/features/weather/presentation/cubit/weather_cubit.dart';
import 'package:weather_test_app/features/weather/presentation/cubit/weather_state.dart';

class WeatherPage extends StatefulWidget {
  static const String routeName = 'weather';
  static const String routePath = '/';

  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final TextEditingController _cityController = TextEditingController();
  bool _hasLoadedCachedWeather = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasLoadedCachedWeather) {
        _hasLoadedCachedWeather = true;
        context.read<WeatherCubit>().loadCachedWeather();
      }
    });
  }

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WeatherCubit>(
      create: (_) => getIt<WeatherCubit>(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Weather Explorer'),
              elevation: 0,
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const _HeaderSection(),
                    const SizedBox(height: 24.0),
                    _SearchSection(
                      controller: _cityController,
                      onSearch: () => _fetchWeather(context),
                    ),
                    const SizedBox(height: 24.0),
                    Expanded(
                      child: BlocBuilder<WeatherCubit, WeatherState>(
                        builder: (context, state) {
                          return AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: _buildState(context, state),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildState(BuildContext context, WeatherState state) {
    if (state is WeatherInitial) {
      return const Center(
        child: Text(
          'Search for a city to see current weather conditions.',
          textAlign: TextAlign.center,
        ),
      );
    }

    if (state is WeatherLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is WeatherLoaded) {
      return WeatherSummaryCard(weather: state.weather);
    }

    if (state is WeatherError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            state.message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }

  void _fetchWeather(BuildContext context) {
    final city = _cityController.text.trim();
    context.read<WeatherCubit>().fetchWeather(city);
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Weather Explorer',
          style: Theme.of(context)
              .textTheme
              .headlineMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8.0),
        Text(
          'Enter any city and get the latest weather with beautiful responsive cards.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}

class _SearchSection extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;

  const _SearchSection({required this.controller, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'City name (example: Egypt)',
            prefixIcon: const Icon(Icons.search),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.0),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
          ),
          onSubmitted: (_) => onSearch(),
        ),
        const SizedBox(height: 16.0),
        ElevatedButton(
          onPressed: onSearch,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0)),
          ),
          child: const Text('Fetch Weather'),
        ),
      ],
    );
  }
}

class WeatherSummaryCard extends StatelessWidget {
  final Weather weather;

  const WeatherSummaryCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(weather.city,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6.0),
                      Text(weather.description,
                          style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ),
                if (weather.iconCode.isNotEmpty)
                  Image.network(
                    weather.iconCode.startsWith('http')
                        ? weather.iconCode
                        : 'https:${weather.iconCode}',
                    width: 72,
                    height: 72,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.cloud, size: 72),
                  ),
              ],
            ),
            const SizedBox(height: 24.0),
            _WeatherMetric(
                label: 'Temperature',
                value: '${weather.temperature.toStringAsFixed(1)}°C'),
            const SizedBox(height: 12.0),
            _WeatherMetric(
                label: 'Feels like',
                value: '${weather.feelsLike.toStringAsFixed(1)}°C'),
            const SizedBox(height: 12.0),
            Wrap(
              spacing: 12.0,
              runSpacing: 12.0,
              children: [
                _WeatherBadge(label: 'Humidity', value: '${weather.humidity}%'),
                _WeatherBadge(
                    label: 'Pressure', value: '${weather.pressure} hPa'),
                _WeatherBadge(
                    label: 'Wind',
                    value: '${weather.windSpeed.toStringAsFixed(1)} kph'),
              ],
            ),
            const SizedBox(height: 24.0),
            Text('Last updated: ${weather.fetchedAt.toLocal()}',
                style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _WeatherMetric extends StatelessWidget {
  final String label;
  final String value;

  const _WeatherMetric({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
      ],
    );
  }
}

class _WeatherBadge extends StatelessWidget {
  final String label;
  final String value;

  const _WeatherBadge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor:
          Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
      label: Text('$label: $value'),
    );
  }
}
