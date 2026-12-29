import 'package:material_ui/material_ui.dart';


import 'network/network_manager.dart';
import "UI/main_window.dart";









class SystemsManager {
	SystemsManager._();

	static final NetworkManager network_manager = NetworkManager();
	static final MainWindow main_window = MainWindow();

	

	static Future<void> initialize() async {

		runApp(main_window);

		await network_manager.initializeSocket();
	}
}