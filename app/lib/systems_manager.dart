import 'network_manager.dart';










class SystemsManager {
	SystemsManager._();

	static final NetworkManager network_manager = NetworkManager();

	static Future<void> initialize() async {
		await network_manager.initializeSocket();
	}
}