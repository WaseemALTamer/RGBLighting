
import 'dart:io' as io;
import 'dart:typed_data';

import 'package:crclib/catalog.dart';

class NetworkManager {
	int port = 39394;
	String broadcastAddress = '255.255.255.255';

	io.RawDatagramSocket? _socket;

	// Initialize UDP socket
	Future<void> initializeSocket() async {
			_socket = await io.RawDatagramSocket.bind(
			io.InternetAddress.anyIPv4,
			0,
		);

		_socket!.broadcastEnabled = true;
		print("socket initialised");
	}




	void sendData(Uint8List data) {
		if (_socket == null) {
			return;
		}

		final checksum = Crc32().convert(data).toBigInt().toInt();
		final crcBytes = Uint8List(4);

		for (var i = 0; i < 4; i++) {
			crcBytes[i] = (checksum >> (i * 8)) & 0xff;
		}

		final bytesCrc = Uint8List.fromList([
			...crcBytes,
			...data,
		]);

		_socket!.send(
			bytesCrc,
			io.InternetAddress(broadcastAddress),
			port,
		);

		//print('Sent $sent bytes to $broadcastAddress:$port');
	}

	// Close UDP socket
	void dispose() {
		_socket?.close();
		_socket = null;
		//print('Socket closed!');
	}
}
