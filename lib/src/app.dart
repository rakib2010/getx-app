import 'package:getx_app/src/imports/core_imports.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    Widget current = _buildMaterialApp(context);

    current = ScreenUtilWrapper(child: current);

    return current;
  }

  Widget _buildMaterialApp(BuildContext context) {
    return GetMaterialApp(
      initialBinding: AppBindings(),
      title: 'getx_app',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(primaryColorHex: '#1198a2'),
      darkTheme: buildDarkTheme(primaryColorHex: '#1198a2'),
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.onboarding,
      getPages: AppRouter.getPages,
      builder: (context, child) {
        Widget current = child!;
        current = SkeletonWrapper(child: current);
        current = SessionListenerWrapper(child: current);
        return current;
      },
    );
  }
}