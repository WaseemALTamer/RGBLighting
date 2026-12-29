import 'package:material_ui/material_ui.dart';
import 'package:app/network/protocol.dart';
import 'package:app/systems_manager.dart';
import 'package:app/ui/shared_data.dart';
import 'dart:typed_data';



class ColorCanvas extends StatefulWidget {
	const ColorCanvas({super.key});

	@override
	State<ColorCanvas> createState() => _ColorCanvasState();
}

class _ColorCanvasState extends State<ColorCanvas> {
	// State for RGB values (UI only)
	double _r = 255;
	double _g = 172;
	double _b = 85;
	
	// Controllers for text fields
	final TextEditingController _startLedController = TextEditingController(text: '0');
	final TextEditingController _endLedController = TextEditingController(text: '${SharedData.target_leds_num}');
	final TextEditingController _hexController = TextEditingController(text: '#FFAC55');
	final TextEditingController _transitionController = TextEditingController(text: '1');
	
	@override
	void dispose() {
		_startLedController.dispose();
		_endLedController.dispose();
		_hexController.dispose();
		_transitionController.dispose();
		super.dispose();
	}
	
	// Apply button callback - extract all values here
	void _onApplyPressed() {
		// Extract RGB values from sliders
		int r = _r.round();
		int g = _g.round();
		int b = _b.round();
		
		// Extract LED range from text fields
		int start_led = int.tryParse(_startLedController.text) ?? 0;
		int end_led = int.tryParse(_endLedController.text) ?? SharedData.target_leds_num;
		
		// Validate: if end_led is smaller than start_led, ignore and return
		if (end_led < start_led) {
			return;
		}
		
		int led_count = end_led - start_led;

		// Extract transition time
		double transition_duration = double.tryParse(_transitionController.text) ?? 1.0;
		
		// HEX value (if needed)
		String hex = _hexController.text;
		
		final message = Message();
		message.content_type = ContentType.command.value;
		
		Command command = Command();
		command.content_type = ContentType.rgb_stream.value;
		
		RGBStream rgb_stream = RGBStream();
		rgb_stream.starting_led = start_led;
		rgb_stream.transition_duration = transition_duration;
		
		Uint8List colorBytes = Uint8List(led_count * 3);
		for (var i = 0; i < led_count; i++) {
			colorBytes[i * 3] = r;     // R
			colorBytes[i * 3 + 1] = g; // G
			colorBytes[i * 3 + 2] = b; // B
		}
		
		BytesStream bytesStream = BytesStream();
		bytesStream.content = colorBytes;
		rgb_stream.content = bytesStream;
		
		command.content = rgb_stream;
		message.content = command;
		
		final data = message.encode();
		SystemsManager.network_manager.sendData(data, 
												SharedData.target_ip_address, 
												SharedData.target_port
											);
	}
	
	// Convert RGB values to hex string and update controller
	void _updateHexFromSliders() {
		String hex = '#${_r.round().toRadixString(16).padLeft(2, '0').toUpperCase()}'
		             '${_g.round().toRadixString(16).padLeft(2, '0').toUpperCase()}'
		             '${_b.round().toRadixString(16).padLeft(2, '0').toUpperCase()}';
		_hexController.text = hex;
	}
	
	// Parse hex string and update sliders
	void _updateSlidersFromHex(String hex) {
		// Remove # if present and validate
		String cleanHex = hex.replaceAll('#', '').trim();
		
		// Only process if it's a valid 6-character hex string
		if (cleanHex.length == 6 && RegExp(r'^[0-9A-Fa-f]{6}$').hasMatch(cleanHex)) {
			setState(() {
				_r = int.parse(cleanHex.substring(0, 2), radix: 16).toDouble();
				_g = int.parse(cleanHex.substring(2, 4), radix: 16).toDouble();
				_b = int.parse(cleanHex.substring(4, 6), radix: 16).toDouble();
			});
		}
	}

	@override
	Widget build(BuildContext context) {
		// Title
		Widget title = const Text(
			'Color Canvas',
			style: TextStyle(
				color: Colors.white,
				fontSize: 24,
				fontWeight: FontWeight.bold,
			),
		);

		// LED range inputs
		Widget ledRangeInputs = Row(
			children: [
				Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							const Text(
								'Start LED',
								style: TextStyle(color: Colors.white),
							),
							const SizedBox(height: 8),
							TextField(
								controller: _startLedController,
								style: const TextStyle(color: Colors.white),
								decoration: InputDecoration(
									filled: true,
									fillColor: const Color(0xFF1A1A1A),
									border: OutlineInputBorder(
										borderRadius: BorderRadius.circular(8),
										borderSide: BorderSide.none,
									),
								),
							),
						],
					),
				),
				const SizedBox(width: 16),
				Expanded(
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							const Text(
								'End LED',
								style: TextStyle(color: Colors.white),
							),
							const SizedBox(height: 8),
							TextField(
								controller: _endLedController,
								style: const TextStyle(color: Colors.white),
								decoration: InputDecoration(
									filled: true,
									fillColor: const Color(0xFF1A1A1A),
									border: OutlineInputBorder(
										borderRadius: BorderRadius.circular(8),
										borderSide: BorderSide.none,
									),
								),
							),
						],
					),
				),
			],
		);

		// RGB sliders row
		Widget rgbSliders = Row(
			crossAxisAlignment: CrossAxisAlignment.center,
			children: [
				// Color preview box
				Container(
					width: 100,
					height: 100,
					decoration: BoxDecoration(
						color: Color.fromARGB(255, _r.round(), _g.round(), _b.round()),
						borderRadius: BorderRadius.circular(12),
					),
				),
				const SizedBox(width: 16),
				// Sliders column
				Expanded(
					child: Column(
						children: [
							_row('R', Colors.red, _r),
							const SizedBox(height: 8),
							_row('G', Colors.green, _g),
							const SizedBox(height: 8),
							_row('B', Colors.blue, _b),
						],
					),
				),
			],
		);

		// HEX color input
		Widget hexInput = Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				const Text(
					'HEX color',
					style: TextStyle(color: Colors.white),
				),
				const SizedBox(height: 8),
				TextField(
					controller: _hexController,
					style: const TextStyle(color: Colors.white),
					onChanged: _updateSlidersFromHex,
					decoration: InputDecoration(
						filled: true,
						fillColor: const Color(0xFF1A1A1A),
						border: OutlineInputBorder(
							borderRadius: BorderRadius.circular(8),
							borderSide: BorderSide.none,
						),
					),
				),
			],
		);

		// Color swatches
		Widget colorSwatches = Wrap(
			spacing: 8,
			runSpacing: 8,
			children: [
				_swatch(const Color(0xFFFFAC55), 'Amber'),
				_swatch(const Color(0xFFFFC0C0), 'Lime'),
				_swatch(const Color(0xFFFFC000), 'Ice'),
				_swatch(const Color(0xFFFF00C0), 'Violet'),
				_swatch(const Color(0xFF6200FF), 'Rose'),
				_swatch(const Color(0xFFFFFFFF), 'White'),
				_swatch(const Color(0xFF000000), 'Off'),
			],
		);

		// Transition duration input
		Widget transitionInput = Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				const Text(
					'Color transition (seconds)',
					style: TextStyle(color: Colors.white),
				),
				const SizedBox(height: 8),
				TextField(
					controller: _transitionController,
					style: const TextStyle(color: Colors.white),
					decoration: InputDecoration(
						filled: true,
						fillColor: const Color(0xFF1A1A1A),
						border: OutlineInputBorder(
							borderRadius: BorderRadius.circular(8),
							borderSide: BorderSide.none,
						),
					),
				),
			],
		);

		// Action buttons - wider, centered
		Widget actionButtons = Center(
			child: SizedBox(
				width: 400,
				height: 50,
				child: ElevatedButton(
					style: ElevatedButton.styleFrom(
						backgroundColor: const Color(0xFFB388FF),
						foregroundColor: Colors.black,
					),
					onPressed: _onApplyPressed,
					child: const Text('Apply'),
				),
			),
		);

		// Main container
		Widget content = Column(
			mainAxisAlignment: MainAxisAlignment.start,
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				title,
				const SizedBox(height: 16),
				ledRangeInputs,
				const SizedBox(height: 16),
				rgbSliders,
				const SizedBox(height: 16),
				hexInput,
				const SizedBox(height: 16),
				colorSwatches,
				const SizedBox(height: 16),
				transitionInput,
				const SizedBox(height: 16),
				actionButtons,
			],
		);

		Widget paddedContent = Container(
			color: const Color(0x7F1F1F1F),
			padding: const EdgeInsets.all(24),
			child: content,
		);

		return paddedContent;
	}

	Widget _row(String label, Color color, double value) {
		return Row(
			children: [
				Text(
					label,
					style: TextStyle(
						color: color,
						fontWeight: FontWeight.bold,
					),
				),
				const SizedBox(width: 8),
				Expanded(
					child: Slider(
						value: value,
						max: 255,
						onChanged: (v) {
							setState(() {
								if (label == 'R') _r = v;
								if (label == 'G') _g = v;
								if (label == 'B') _b = v;
								_updateHexFromSliders();
							});
						},
					),
				),
				SizedBox(
					width: 40,
					child: Text(
						value.round().toString(),
						style: const TextStyle(color: Colors.white),
					),
				),
			],
		);
	}

	Widget _swatch(Color color, String title) {
		return Tooltip(
			message: title,
			child: GestureDetector(
				onTap: () {
					setState(() {
						_r = (color.r * 255.0).round().clamp(0, 255).toDouble();
						_g = (color.g * 255.0).round().clamp(0, 255).toDouble();
						_b = (color.b * 255.0).round().clamp(0, 255).toDouble();
						_updateHexFromSliders();
					});
				},
				child: Container(
					width: 40,
					height: 40,
					decoration: BoxDecoration(
						color: color,
						borderRadius: BorderRadius.circular(8),
					),
				),
			),
		);
	}
}