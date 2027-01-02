// THIS CODE IS GENERATED. DO NOT EDIT.
// Update protocol.py and run generate_dart.py to regenerate it.

import 'dart:convert';
import 'dart:typed_data';

const int protocolVersion = 2;

enum ContentType {
      none(0),
      bytes_stream(1),
      message(2),
      command(3),
      information(4),
      discovery(5),
      wifi_connect(6),
      set_device_status(7),
      set_device_name(8),
      set_date_time(9),
      set_sequence(10),
      set_setting(11),
      set_brightness(12),
      rgb_stream(13);
   final int value;
      const ContentType(this.value);
}

enum DeviceStatus {
      none(0),
      booting(1),
      normal(2),
      network_error(3),
      unknown_error(4);
   final int value;
      const DeviceStatus(this.value);
}

enum SequenceType {
      none(0),
      rainbow(1),
      breathing(2),
      wave(3),
      color_cycle(4),
      sleep(5),
      wakeup(6),
      color_wipe(7),
      chase(8),
      pulse(9),
      fire(10),
      twinkle(11),
      scanner(12),
      progress(13),
      alert(14),
      dangour(15),
      notification(16);
   final int value;
      const SequenceType(this.value);
}

class FieldSpec {
    final String type;
    final int size;
    const FieldSpec(this.type, this.size);
}

Uint8List encodeInt(int value, int size) {
    if (value < 0) {
        throw RangeError('Negative integers are not supported');
    }

    if (size < 8 && value >= (1 << (size * 8))) {
        throw RangeError('Integer does not fit in $size bytes');
    }

    return Uint8List.fromList(
        List.generate(size, (i) => (value >> (i * 8)) & 0xff),
    );
}

int decodeInt(List<int> bytes) {
    var value = 0;
    for (var i = bytes.length - 1; i >= 0; i--) value = (value << 8) | bytes[i];
    return value;
}

class MessageBase {
    Map<String, FieldSpec> get fields => const {};
    Uint8List encode() => Uint8List(0);
    MessageBase decode(List<int> data) => this;
}

Uint8List encodeString(String value, int size, String name) {
    final bytes = utf8.encode(value);
    if (bytes.length > size) throw RangeError('Field $name is too long');
    return Uint8List.fromList([...bytes, ...List.filled(size - bytes.length, 0)]);
}

String decodeString(List<int> data, int offset, int size) {
    var end = size;
    while (end > 0 && data[offset + end - 1] == 0) end--;
    return utf8.decode(data.sublist(offset, offset + end));
}

Uint8List encodeFloat(double value, int size) {
    final data = ByteData(size);
    if (size == 4) data.setFloat32(0, value, Endian.little);
    else if (size == 8) data.setFloat64(0, value, Endian.little);
    else throw FormatException('Invalid float size: $size');
    return data.buffer.asUint8List();
}

double decodeFloat(List<int> bytes, int offset, int size) {
    final view = ByteData.sublistView(Uint8List.fromList(bytes.sublist(offset, offset + size)));
    return size == 4 ? view.getFloat32(0, Endian.little) : view.getFloat64(0, Endian.little);
}

class BytesStream extends MessageBase {
  int length = 0;
  Uint8List content = Uint8List(0);

     @override
     Map<String, FieldSpec> get fields => {
     'length': FieldSpec('int', 4),
     };

   @override
   Uint8List encode() {
       length = content.length;
       return Uint8List.fromList([...encodeInt(length, 4), ...content]);
   }

   @override
   BytesStream decode(List<int> data) {
       if (data.length < 4) throw FormatException('Incomplete BytesStream header');
       length = decodeInt(data.sublist(0, 4));
       content = Uint8List.fromList(data.sublist(4));
       return this;
   }
}

class Command extends MessageBase {
  int sequence_number = 0;
  int content_type = 0;
  MessageBase? content = null;

     @override
     Map<String, FieldSpec> get fields => {
     'sequence_number': FieldSpec('int', 8),
     'content_type': FieldSpec('int', 1),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(sequence_number, 8));
    out.addAll(encodeInt(content_type, 1));
    final nested = content;
    if (nested != null) out.addAll(nested.encode());
    return Uint8List.fromList(out);
  }

    @override
    Command decode(List<int> data) {
    var offset = 0;
    if (offset + 8 > data.length) throw FormatException('Incomplete field sequence_number');
    sequence_number = decodeInt(data.sublist(offset, offset + 8));
    offset += 8;
    if (offset + 1 > data.length) throw FormatException('Incomplete field content_type');
    content_type = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    final factory = messageTypeRegistry[content_type];
    if (factory != null && content_type != ContentType.none.value && offset < data.length) {
         content = factory()..decode(data.sublist(offset));
    }
    return this;
  }
}

class Discovery extends MessageBase {

     @override
     Map<String, FieldSpec> get fields => {
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    return Uint8List.fromList(out);
  }

    @override
    Discovery decode(List<int> data) {
    var offset = 0;
    return this;
  }
}

class Information extends MessageBase {
  int firmware_version = 0;
  int device_type = 0;
  int led_count = 0;
  int status = 0;

     @override
     Map<String, FieldSpec> get fields => {
     'firmware_version': FieldSpec('int', 4),
     'device_type': FieldSpec('int', 1),
     'led_count': FieldSpec('int', 2),
     'status': FieldSpec('int', 1),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(firmware_version, 4));
    out.addAll(encodeInt(device_type, 1));
    out.addAll(encodeInt(led_count, 2));
    out.addAll(encodeInt(status, 1));
    return Uint8List.fromList(out);
  }

    @override
    Information decode(List<int> data) {
    var offset = 0;
    if (offset + 4 > data.length) throw FormatException('Incomplete field firmware_version');
    firmware_version = decodeInt(data.sublist(offset, offset + 4));
    offset += 4;
    if (offset + 1 > data.length) throw FormatException('Incomplete field device_type');
    device_type = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 2 > data.length) throw FormatException('Incomplete field led_count');
    led_count = decodeInt(data.sublist(offset, offset + 2));
    offset += 2;
    if (offset + 1 > data.length) throw FormatException('Incomplete field status');
    status = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    return this;
  }
}

class Message extends MessageBase {
  int version = 2;
  String device_name = '';
  int mac_address = 0;
  double time_stamp = 0;
  int is_encrypted = 0;
  int content_type = 0;
  MessageBase? content = null;

     @override
     Map<String, FieldSpec> get fields => {
     'version': FieldSpec('int', 1),
     'device_name': FieldSpec('string', 64),
     'mac_address': FieldSpec('int', 6),
     'time_stamp': FieldSpec('float', 8),
     'is_encrypted': FieldSpec('int', 1),
     'content_type': FieldSpec('int', 1),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(version, 1));
    out.addAll(encodeString(device_name, 64, 'device_name'));
    out.addAll(encodeInt(mac_address, 6));
    out.addAll(encodeFloat(time_stamp, 8));
    out.addAll(encodeInt(is_encrypted, 1));
    out.addAll(encodeInt(content_type, 1));
    final nested = content;
    if (nested != null) out.addAll(nested.encode());
    return Uint8List.fromList(out);
  }

    @override
    Message decode(List<int> data) {
    var offset = 0;
    if (offset + 1 > data.length) throw FormatException('Incomplete field version');
    version = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 64 > data.length) throw FormatException('Incomplete field device_name');
    device_name = decodeString(data, offset, 64);
    offset += 64;
    if (offset + 6 > data.length) throw FormatException('Incomplete field mac_address');
    mac_address = decodeInt(data.sublist(offset, offset + 6));
    offset += 6;
    if (offset + 8 > data.length) throw FormatException('Incomplete field time_stamp');
    time_stamp = decodeFloat(data, offset, 8);
    offset += 8;
    if (offset + 1 > data.length) throw FormatException('Incomplete field is_encrypted');
    is_encrypted = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 1 > data.length) throw FormatException('Incomplete field content_type');
    content_type = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    final factory = messageTypeRegistry[content_type];
    if (factory != null && content_type != ContentType.none.value && offset < data.length) {
         content = factory()..decode(data.sublist(offset));
    }
    return this;
  }
}

class RGBStream extends MessageBase {
  int starting_led = 0;
  double transition_duration = 0;
  MessageBase? content = null;

     @override
     Map<String, FieldSpec> get fields => {
     'starting_led': FieldSpec('int', 2),
     'transition_duration': FieldSpec('float', 4),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(starting_led, 2));
    out.addAll(encodeFloat(transition_duration, 4));
    final nested = content;
    if (nested != null) out.addAll(nested.encode());
    return Uint8List.fromList(out);
  }

    @override
    RGBStream decode(List<int> data) {
    var offset = 0;
    if (offset + 2 > data.length) throw FormatException('Incomplete field starting_led');
    starting_led = decodeInt(data.sublist(offset, offset + 2));
    offset += 2;
    if (offset + 4 > data.length) throw FormatException('Incomplete field transition_duration');
    transition_duration = decodeFloat(data, offset, 4);
    offset += 4;
    return this;
  }
}

class SetBrightness extends MessageBase {
  int value = 0;
  double transition_duration = 0;

     @override
     Map<String, FieldSpec> get fields => {
     'value': FieldSpec('int', 1),
     'transition_duration': FieldSpec('float', 4),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(value, 1));
    out.addAll(encodeFloat(transition_duration, 4));
    return Uint8List.fromList(out);
  }

    @override
    SetBrightness decode(List<int> data) {
    var offset = 0;
    if (offset + 1 > data.length) throw FormatException('Incomplete field value');
    value = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 4 > data.length) throw FormatException('Incomplete field transition_duration');
    transition_duration = decodeFloat(data, offset, 4);
    offset += 4;
    return this;
  }
}

class SetDateTime extends MessageBase {
  int seconds = 0;
  int minutes = 0;
  int hours = 0;
  int day = 0;
  int month = 0;
  int year = 0;

     @override
     Map<String, FieldSpec> get fields => {
     'seconds': FieldSpec('int', 1),
     'minutes': FieldSpec('int', 1),
     'hours': FieldSpec('int', 1),
     'day': FieldSpec('int', 1),
     'month': FieldSpec('int', 1),
     'year': FieldSpec('int', 4),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(seconds, 1));
    out.addAll(encodeInt(minutes, 1));
    out.addAll(encodeInt(hours, 1));
    out.addAll(encodeInt(day, 1));
    out.addAll(encodeInt(month, 1));
    out.addAll(encodeInt(year, 4));
    return Uint8List.fromList(out);
  }

    @override
    SetDateTime decode(List<int> data) {
    var offset = 0;
    if (offset + 1 > data.length) throw FormatException('Incomplete field seconds');
    seconds = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 1 > data.length) throw FormatException('Incomplete field minutes');
    minutes = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 1 > data.length) throw FormatException('Incomplete field hours');
    hours = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 1 > data.length) throw FormatException('Incomplete field day');
    day = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 1 > data.length) throw FormatException('Incomplete field month');
    month = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 4 > data.length) throw FormatException('Incomplete field year');
    year = decodeInt(data.sublist(offset, offset + 4));
    offset += 4;
    return this;
  }
}

class SetDeviceName extends MessageBase {
  String device_name = '';

     @override
     Map<String, FieldSpec> get fields => {
     'device_name': FieldSpec('string', 64),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeString(device_name, 64, 'device_name'));
    return Uint8List.fromList(out);
  }

    @override
    SetDeviceName decode(List<int> data) {
    var offset = 0;
    if (offset + 64 > data.length) throw FormatException('Incomplete field device_name');
    device_name = decodeString(data, offset, 64);
    offset += 64;
    return this;
  }
}

class SetDeviceStatus extends MessageBase {
  int status = 0;

     @override
     Map<String, FieldSpec> get fields => {
     'status': FieldSpec('int', 1),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(status, 1));
    return Uint8List.fromList(out);
  }

    @override
    SetDeviceStatus decode(List<int> data) {
    var offset = 0;
    if (offset + 1 > data.length) throw FormatException('Incomplete field status');
    status = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    return this;
  }
}

class SetSequence extends MessageBase {
  int sequence = 0;
  double speed = 1.0;
  double width = 0;
  double height = 0;
  int direction = 0;
  int color_one = 0;
  int color_two = 0;
  int color_three = 0;
  int color_four = 0;
  int color_five = 0;

     @override
     Map<String, FieldSpec> get fields => {
     'sequence': FieldSpec('int', 1),
     'speed': FieldSpec('float', 4),
     'width': FieldSpec('float', 4),
     'height': FieldSpec('float', 4),
     'direction': FieldSpec('int', 1),
     'color_one': FieldSpec('int', 3),
     'color_two': FieldSpec('int', 3),
     'color_three': FieldSpec('int', 3),
     'color_four': FieldSpec('int', 3),
     'color_five': FieldSpec('int', 3),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeInt(sequence, 1));
    out.addAll(encodeFloat(speed, 4));
    out.addAll(encodeFloat(width, 4));
    out.addAll(encodeFloat(height, 4));
    out.addAll(encodeInt(direction, 1));
    out.addAll(encodeInt(color_one, 3));
    out.addAll(encodeInt(color_two, 3));
    out.addAll(encodeInt(color_three, 3));
    out.addAll(encodeInt(color_four, 3));
    out.addAll(encodeInt(color_five, 3));
    return Uint8List.fromList(out);
  }

    @override
    SetSequence decode(List<int> data) {
    var offset = 0;
    if (offset + 1 > data.length) throw FormatException('Incomplete field sequence');
    sequence = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 4 > data.length) throw FormatException('Incomplete field speed');
    speed = decodeFloat(data, offset, 4);
    offset += 4;
    if (offset + 4 > data.length) throw FormatException('Incomplete field width');
    width = decodeFloat(data, offset, 4);
    offset += 4;
    if (offset + 4 > data.length) throw FormatException('Incomplete field height');
    height = decodeFloat(data, offset, 4);
    offset += 4;
    if (offset + 1 > data.length) throw FormatException('Incomplete field direction');
    direction = decodeInt(data.sublist(offset, offset + 1));
    offset += 1;
    if (offset + 3 > data.length) throw FormatException('Incomplete field color_one');
    color_one = decodeInt(data.sublist(offset, offset + 3));
    offset += 3;
    if (offset + 3 > data.length) throw FormatException('Incomplete field color_two');
    color_two = decodeInt(data.sublist(offset, offset + 3));
    offset += 3;
    if (offset + 3 > data.length) throw FormatException('Incomplete field color_three');
    color_three = decodeInt(data.sublist(offset, offset + 3));
    offset += 3;
    if (offset + 3 > data.length) throw FormatException('Incomplete field color_four');
    color_four = decodeInt(data.sublist(offset, offset + 3));
    offset += 3;
    if (offset + 3 > data.length) throw FormatException('Incomplete field color_five');
    color_five = decodeInt(data.sublist(offset, offset + 3));
    offset += 3;
    return this;
  }
}

class SetSetting extends MessageBase {

     @override
     Map<String, FieldSpec> get fields => {
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    return Uint8List.fromList(out);
  }

    @override
    SetSetting decode(List<int> data) {
    var offset = 0;
    return this;
  }
}

class WifiConnect extends MessageBase {
  String ssid = '';
  String password = '';

     @override
     Map<String, FieldSpec> get fields => {
     'ssid': FieldSpec('string', 32),
     'password': FieldSpec('string', 64),
     };

    @override
    Uint8List encode() {
    final out = <int>[];
    out.addAll(encodeString(ssid, 32, 'ssid'));
    out.addAll(encodeString(password, 64, 'password'));
    return Uint8List.fromList(out);
  }

    @override
    WifiConnect decode(List<int> data) {
    var offset = 0;
    if (offset + 32 > data.length) throw FormatException('Incomplete field ssid');
    ssid = decodeString(data, offset, 32);
    offset += 32;
    if (offset + 64 > data.length) throw FormatException('Incomplete field password');
    password = decodeString(data, offset, 64);
    offset += 64;
    return this;
  }
}

final Map<int, MessageBase Function()> messageTypeRegistry = {
      1: BytesStream.new,
  2: Message.new,
  3: Command.new,
  4: Information.new,
  5: Discovery.new,
  6: WifiConnect.new,
  7: SetDeviceStatus.new,
  8: SetDeviceName.new,
  9: SetDateTime.new,
  10: SetSequence.new,
  11: SetSetting.new,
  12: SetBrightness.new,
  13: RGBStream.new,
};
