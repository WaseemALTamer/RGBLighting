import 'package:material_ui/material_ui.dart';




import 'package:app/ui/pages/page_home.dart';




class MainWindow extends StatelessWidget {
	const MainWindow({super.key});

	static PageHome home_page = PageHome();

	static MaterialApp material_app  = MaterialApp(
		debugShowCheckedModeBanner: false,
		initialRoute: '/',
		routes: {
			'/': (context) => PageHome(),
		},
 	);


	@override
	Widget build(BuildContext context) {


		return material_app;
	}


}