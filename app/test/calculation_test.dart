import 'package:flutter_test/flutter_test.dart';

int add(int a, int b) {
	return a + b;
}

void main() {
	test('Adding two numbers returns their sum', () {
		final result = add(5, 3);

		expect(result, 8);
	});
}