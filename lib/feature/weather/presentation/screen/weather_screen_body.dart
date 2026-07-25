import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/core/extension/context_extention.dart';
 import 'package:weather_app/core/theming/app_colors.dart';
import 'package:weather_app/feature/weather/domain/entity/weather_entity.dart';
import 'package:weather_app/feature/weather/presentation/screen/widgets/button_widget.dart';
import 'package:weather_app/feature/weather/presentation/screen/widgets/card_widget.dart';
import 'package:weather_app/feature/weather/presentation/screen/widgets/search_widget.dart';
import 'package:weather_app/feature/weather/presentation/screen/widgets/weather_details.dart';
import 'package:weather_app/feature/weather/presentation/view_model/weather_event.dart';
import 'package:weather_app/feature/weather/presentation/view_model/weather_state.dart';
import 'package:weather_app/feature/weather/presentation/view_model/weather_view_model.dart';

class WeatherScreenBody extends StatefulWidget {
  const WeatherScreenBody({super.key});

  @override
  State<WeatherScreenBody> createState() => _WeatherScreenBodyState();
}

class _WeatherScreenBodyState extends State<WeatherScreenBody> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final viewModel = context.read<WeatherViewModel>();
    return  Column(
          children: [
            Row(
              children: [
                SearchWidget(
                  controller: _searchController,
                ),
                SizedBox(width:8),
                ButtonWidget(
                  text: context.l10n.search,
                  onPressed: () {
                    viewModel.doIntent(
                      WeatherSearch(_searchController.text),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: BlocBuilder<WeatherViewModel, WeatherState>(
                builder: (context, state) {
                  final weatherState = state.weatherState;
                  if (weatherState?.isLoading == true) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (weatherState?.errorMessage != null) {
                    return Center(
                      child: Text(
                        weatherState!.errorMessage!,
                        style:   TextStyle(color: AppColors.error),
                      ),
                    );
                  }
                  final WeatherEntity? weather = weatherState?.data;
                  if (weather == null) {
                    return   Center(
                      child: Text(
                      context.l10n.searchForACity
                      ),
                    );
                  }
                  return SingleChildScrollView(
                    child:InkWell(
                      child:  CardWidget(
                        weather: weather,
                      ),
                      onTap: (){
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => WeatherDetails(
                                weather: weather,
                              ),
                            ),);
                      },
                    )
                  );
                },
              ),
            ),

          ],
        );
  }
}
