import 'package:material_ui/material_ui.dart';



import 'package:app/UI/containers/buttons/brightness_off_button.dart';
import 'package:app/UI/containers/buttons/brightness_on_button.dart';
import 'package:app/ui/containers/color_canvas.dart';






class PageHome extends StatelessWidget{

	const PageHome({super.key});

	static BrightnessOffButton off_button = BrightnessOffButton();
	static BrightnessOnButton on_button = BrightnessOnButton();


	@override
	Widget build(BuildContext context) {


		Column column = Column(
			mainAxisAlignment: MainAxisAlignment.center,
			children: [
			off_button,
			on_button,
			ColorCanvas(),
			],
		);

		SingleChildScrollView scrollable = SingleChildScrollView(
			child: column,
		);

		Center center = Center(
			child: scrollable,
		);

		Scaffold scaffold = Scaffold(
			body: center,
			backgroundColor: const Color.fromARGB(0, 0, 0, 255),
		);

		return scaffold;
	}
}