import 'package:flutter_test/flutter_test.dart';
import "package:app/network/protocol.dart";



void main() {
	test('Protocal Message test', () {
		

		final message = Message();
		message.content_type = ContentType.command.value;
		Command command = Command();
		command.content_type = ContentType.set_sequence.value;
		SetSequence set_sequence = SetSequence();
		set_sequence.sequence = SequenceType.color_cycle.value;
		set_sequence.color_one = int.parse("ff0086", radix: 16);
		set_sequence.color_two = int.parse("ffffff", radix: 16);
		set_sequence.width = 45;
		set_sequence.speed = 9;
		set_sequence.direction = 1;

		command.content = set_sequence;
		message.content = command;
	
		final data = message.encode();

		final expected = <int>[2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 
								0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 
								0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 
								0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 
								0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3, 0, 0, 0, 0, 
								0, 0, 0, 0, 10, 4, 0, 0, 16, 65, 0, 0, 52, 66, 0, 0, 
								0, 0, 1, 134, 0, 255, 255, 255, 255, 0, 0, 0, 0, 0, 
								0, 0, 0, 0];


			expect(data, expected);
	});
}