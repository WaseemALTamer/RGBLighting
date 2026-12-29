







class Settings {
	Settings._();

	static String broad_cast_address = '255.255.255.255';
	static int port = 39394;


	static int leds_num = 150; // this is a fallback value

	static double brightness_on_transition = 3.0; // in seconds
	static double brightness_off_transition = 1.0; // in seconds
	static int brightness_on_value = 178; // 0-255
}