import 'package:flutter/material.dart';
import 'package:weather_app/core/extension/context_extention.dart';
import 'package:weather_app/core/theming/app_colors.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

class WeatherDetails extends StatelessWidget {
  final WeatherEntity weather;

  const WeatherDetails({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/Image.png'),
          fit: BoxFit.cover,
        ),
      ),
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              '${weather.city} , ${weather.country}',
              style: const TextStyle(color: AppColors.white, fontSize: 26),
            ),

            const SizedBox(height: 30),

            Image.network(
              weather.icon.startsWith('//')
                  ? 'https:${weather.icon}'
                  : weather.icon,
              fit: BoxFit.fill,
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${weather.temperatureC.toInt()}°C",
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 34),
                Text(
                  "${weather.temperatureF.toInt()}°F",
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            Text(
              weather.condition,
              style: const TextStyle(
                color: AppColors.secondaryDark,
                fontSize: 22,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              weather.localTime,
              style: const TextStyle(
                color: AppColors.secondaryLight,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 35),

            const Divider(color: AppColors.secondaryLight),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: _WeatherInfo(
                    Icons.air,
                    "${weather.windSpeed} ${context.l10n.kmh}",
                    context.l10n.wind,
                  ),
                ),
                Expanded(
                  child: _WeatherInfo(
                    Icons.water_drop_outlined,
                    "${weather.humidity}%",
                    context.l10n.humidity,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: _WeatherInfo(
                    Icons.thermostat,
                    "${weather.pressure} ${context.l10n.mb}",
                    context.l10n.pressure,
                  ),
                ),
                Expanded(
                  child: _WeatherInfo(
                    Icons.cloud,
                    weather.condition,
                    context.l10n.condition,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherInfo extends StatelessWidget {
  final IconData icon;
  final String value;
  final String title;

  const _WeatherInfo(this.icon, this.value, this.title);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.white, size: 28),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: AppColors.white, fontSize: 24),
            ),
            Text(
              value,
              style: const TextStyle(color: AppColors.white, fontSize: 24),
            ),
          ],
        ),
      ],
    );
  }
}
