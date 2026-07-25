import 'package:flutter/material.dart';
 import 'package:weather_app/core/theming/app_colors.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';

class CardWidget extends StatelessWidget {
  final WeatherEntity weather;

  const CardWidget({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16 , vertical: 8),
        child: Row(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    Text(
                      weather.city,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.location_on_outlined, color: AppColors.primary),
                  ],
                ),

                const SizedBox(width: 12),

                Text(
                  '${weather.temperatureC}°C',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Spacer(),
                 if (weather.icon.isNotEmpty)
                  Image.network(weather.icon, width: 64, height: 64),
               ],
        ),
      ),
    );
  }
}

