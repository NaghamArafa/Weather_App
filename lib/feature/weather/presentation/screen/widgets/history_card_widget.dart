import 'package:flutter/material.dart';
import 'package:weather_app/core/theming/app_colors.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

class HistoryCard extends StatelessWidget {
  final WeatherEntity weather;
  final VoidCallback onTap;

  const HistoryCard({
    super.key,
    required this.weather,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        onTap: onTap,

        leading: Image.network(
          weather.icon.startsWith('//')
              ? 'https:${weather.icon}'
              : weather.icon,
          width: 45,
        ),

        title: Text(
          weather.city,
          style: const TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          "${weather.temperatureC.toInt()}°C • ${weather.condition}",
          style: const TextStyle(
            color: AppColors.secondaryLight,
          ),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: AppColors.white,
          size: 18,
        ),
      ),
    );
  }
}