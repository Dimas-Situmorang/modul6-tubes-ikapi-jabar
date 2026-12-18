import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'models/store_model.dart';
import 'cubit/theme_cubit.dart';
import 'theme/app_theme.dart';
import 'navigation/app_routes.dart';

void main() => runApp(
  MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => IkapiStoreModel()),
      BlocProvider(create: (_) => ThemeCubit()),
    ],
    child: const IkapiApp(),
  ),
);

class IkapiApp extends StatelessWidget {
  const IkapiApp({super.key});
  @override
  Widget build(BuildContext context) => BlocBuilder<ThemeCubit, ThemeMode>(
    builder: (context, mode) => MaterialApp(
      title: 'IKAPI Store Jawa Barat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: mode,
      initialRoute: AppRoutes.beranda,
      routes: AppRoutes.daftarRoute(),
      onGenerateRoute: AppRoutes.bentukRoute,
      onUnknownRoute: AppRoutes.routeTidakDikenal,
    ),
  );
}
