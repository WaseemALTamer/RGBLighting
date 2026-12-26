import 'package:material_ui/material_ui.dart';
import "systems_manager.dart";
import 'protocol.dart';





void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});



  @override
  State<MyApp> createState() => _MyAppState();
}



class _MyAppState extends State<MyApp> {

	void on_press(){
		final message = Message();
		message.content_type = ContentType.command.value;
		Command command = Command();
		command.content_type = ContentType.set_brightness.value;
		SetBrightness set_brightness = SetBrightness();
		set_brightness.value = 0;
		set_brightness.transition_duration = 1;
		command.content = set_brightness;
		message.content = command;
	
		final data = message.encode();

		SystemsManager.network_manager.sendData(data);

	}




	@override
	Widget build(BuildContext context) {

		SystemsManager.initialize();


		final title = SizedBox(
			width: 250,
			height: 120,
			child: ElevatedButton(
				onPressed: on_press,
				child: const Text('Click Me'),
			),
		);

		Center content = Center(
			child: title
		);


		Scaffold scaffold = Scaffold(
			backgroundColor: Colors.black,
			body: content
		);

		return MaterialApp(
			debugShowCheckedModeBanner: false,
			home: scaffold 
		);
	}
}
