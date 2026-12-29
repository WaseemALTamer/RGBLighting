import 'package:material_ui/material_ui.dart';


import "package:app/network/protocol.dart";
import "package:app/systems_manager.dart";
import 'package:app/ui/shared_data.dart';
import 'package:app/settings.dart';



class BrightnessOnButton extends StatelessWidget {
	const BrightnessOnButton({super.key});
	void on_press() {
		final message = Message();
		message.content_type = ContentType.command.value;
		Command command = Command();
		command.content_type = ContentType.set_brightness.value;
		SetBrightness set_brightness = SetBrightness();
		set_brightness.value = Settings.brightness_on_value;
		set_brightness.transition_duration = Settings.brightness_on_transition;
		command.content = set_brightness;
		message.content = command;
		final data = message.encode();
		
		SystemsManager.network_manager.sendData(data, 
										SharedData.target_ip_address, 
										SharedData.target_port
									);
	}

  	@override
	Widget build(BuildContext context) {
		return ElevatedButton(
			style: ElevatedButton.styleFrom(
				backgroundColor: const Color(0xFF1F1F1F),
				foregroundColor: Colors.white, // text color
			),
			onPressed: on_press,
			child: const Text('ON'),
		);
	}

}
