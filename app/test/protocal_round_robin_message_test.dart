
import 'package:flutter_test/flutter_test.dart';
import 'package:app/network/protocol.dart';
import 'dart:typed_data';

void main() {
  test('Protocol RGBMessage round-trip message test', () {
    // Arrange: Create the original message.
    final message = Message()
      ..content_type = ContentType.command.value;

	final decoded = Message();

    final command = Command()
      ..content_type = ContentType.rgb_stream.value;

	final bytesStream = BytesStream()
	..content = Uint8List.fromList(
		List.generate(150 * 3, (index) {
		const values = [255, 192, 192];
		return values[index % 3];
		}),
	);



    final rgbStream = RGBStream()
      ..starting_led = 0
      ..transition_duration = 2
      ..content = bytesStream;

    command.content = rgbStream;
    message.content = command;

    // Act: Encode and decode.
    final encoded = message.encode();


    decoded.decode(encoded);

    // Assert: Compare decoded values.
    expect(decoded.content_type, message.content_type);

    final decodedCommand = decoded.content as Command;
    expect(decodedCommand.content_type, command.content_type);

    final decodedRGB = decodedCommand.content as RGBStream;
    expect(decodedRGB.starting_led, 0);
    expect(decodedRGB.transition_duration, 2);
  });
}
