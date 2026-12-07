import 'package:material_ui/material_ui.dart';
import 'package:numbergen/pages/dashboard_page.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: true, home: DashboardPage());
  }
}
