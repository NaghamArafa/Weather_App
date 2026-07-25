
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/di/di.dart';
import 'package:weather_app/core/extension/context_extention.dart';
import 'package:weather_app/core/theming/app_colors.dart';
import 'package:weather_app/feature/weather/presentation/screen/weather_screen_body.dart';
import 'package:weather_app/feature/weather/presentation/view_model/weather_state.dart';
import 'package:weather_app/feature/weather/presentation/view_model/weather_view_model.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<WeatherViewModel>(),
      child: BlocListener<WeatherViewModel, WeatherState>(
        listenWhen: (previous, current) =>
        previous.weatherState != current.weatherState,
        listener: (context, state) {
          final weatherState = state.weatherState;

          if (weatherState?.data != null) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          } else if (weatherState?.errorMessage != null) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(weatherState!.errorMessage!),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/Image.png'),
              fit: BoxFit.cover,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child:  Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor:Colors.transparent,
              title:   Text(context.l10n.weatherSearch,
                style: TextStyle(
                    color: AppColors.white,
                    fontSize: 28,
                    fontWeight:FontWeight.bold
                ),),
              centerTitle: true,
            ),
            body: WeatherScreenBody(),
          )
        )
      ),
    );
  }
}
