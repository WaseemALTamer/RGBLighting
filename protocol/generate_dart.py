from pathlib import Path
BASE_DIR = Path(__file__).resolve().parent




from dataclasses import MISSING, fields, is_dataclass
from enum import Enum
import inspect
import protocol
import os



def dart_enum(enum_cls):
    values = ",\n".join(
        f"      {member.name.lower()}({member.value})" for member in enum_cls
    )
    return (
        f"enum {enum_cls.__name__} {{\n{values};\n"
        "   final int value;\n"
        f"      const {enum_cls.__name__}(this.value);\n"
        "}"
    )


def dart_default(value, default_factory):
    if isinstance(value, Enum):
        return str(value.value)
    if value is not MISSING:
        if isinstance(value, str):
            return repr(value)
        if value is None:
            return "null"
        if isinstance(value, bool):
            return str(value).lower()
        return str(value)
    if default_factory is not MISSING:
        return "0"
    return "null"


def generate_message_class(cls):
    lines = [f"class {cls.__name__} extends MessageBase {{"]
    for field in fields(cls):
        name = field.name
        if name == "content":
            field_type = "Uint8List" if cls is protocol.BytesStream else "MessageBase"
            nullable = "?" if cls is not protocol.BytesStream else ""
            default = "Uint8List(0)" if cls is protocol.BytesStream else "null"
        else:
            py_type, _ = cls.__fields__.get(name, (int, 0))
            field_type = {str: "String", int: "int", float: "double"}[py_type]
            nullable = ""
            default = dart_default(field.default, field.default_factory)
        lines.append(f"  {field_type}{nullable} {name} = {default};")

    lines.extend(["", "     @override", "     Map<String, FieldSpec> get fields => {"])
    for name, (field_type, size) in cls.__fields__.items():
        kind = {str: "string", int: "int", float: "float"}[field_type]
        lines.append(f"     '{name}': FieldSpec('{kind}', {size}),")
    lines.extend(["     };"])
    if cls is protocol.BytesStream:
        lines.extend([
            "",
            "   @override",
            "   Uint8List encode() {",
            "       length = content.length;",
            "       return Uint8List.fromList([...encodeInt(length, 4), ...content]);",
            "   }",
            "",
            "   @override",
            "   BytesStream decode(List<int> data) {",
            "       if (data.length < 4) throw FormatException('Incomplete BytesStream header');",
            "       length = decodeInt(data.sublist(0, 4));",
            "       content = Uint8List.fromList(data.sublist(4));",
            "       return this;",
            "   }",
        ])
    else:
        lines.extend(["", "    @override", "    Uint8List encode() {", "    final out = <int>[];"])
        for name, (field_type, size) in cls.__fields__.items():
            if field_type is str:
                lines.append(f"    out.addAll(encodeString({name}, {size}, '{name}'));")
            elif field_type is int:
                lines.append(f"    out.addAll(encodeInt({name}, {size}));")
            else:
                lines.append(f"    out.addAll(encodeFloat({name}, {size}));")
        if any(field.name == "content" for field in fields(cls)):
            lines.extend(["    final nested = content;", "    if (nested != null) out.addAll(nested.encode());"])
        lines.extend(["    return Uint8List.fromList(out);", "  }", "", "    @override", f"    {cls.__name__} decode(List<int> data) {{", "    var offset = 0;"])
        for name, (field_type, size) in cls.__fields__.items():
            if field_type is str:
                expression = f"decodeString(data, offset, {size})"
            elif field_type is int:
                expression = f"decodeInt(data.sublist(offset, offset + {size}))"
            else:
                expression = f"decodeFloat(data, offset, {size})"
            lines.append(f"    if (offset + {size} > data.length) throw FormatException('Incomplete field {name}');")
            lines.append(f"    {name} = {expression};")
            lines.append(f"    offset += {size};")
        if "content_type" in cls.__fields__ and any(field.name == "content" for field in fields(cls)):
            lines.extend([
                "    final factory = messageTypeRegistry[content_type];",
                "    if (factory != null && content_type != ContentType.none.value && offset < data.length) {",
                "         content = factory()..decode(data.sublist(offset));",
                "    }",
            ])
        lines.extend(["    return this;", "  }"])
    lines.extend(["}"])
    return "\n".join(lines)


def build_source():
    enums = []
    messages = []
    for _, cls in inspect.getmembers(protocol, inspect.isclass):
        if cls.__module__ != protocol.__name__ or cls is protocol.MessageBase:
            continue
        if is_dataclass(cls) and issubclass(cls, protocol.MessageBase):
            messages.append(cls)
        elif issubclass(cls, Enum):
            enums.append(cls)

    enum_source = "\n\n".join(dart_enum(cls) for cls in enums)
    class_source = "\n\n".join(generate_message_class(cls) for cls in messages)
    registry = "\n".join(
        f"  {member.value}: {next((cls.__name__ for cls in messages if cls.__name__ == mapping.__name__), mapping.__name__)}.new,"
        for member, mapping in protocol.MESSAGE_TYPE_REGISTRY.items()
    )
    return f'''// THIS CODE IS GENERATED. DO NOT EDIT.
// Update protocol.py and run generate_dart.py to regenerate it.

import 'dart:convert';
import 'dart:typed_data';

const int protocolVersion = {protocol._version};

{enum_source}

class FieldSpec {{
    final String type;
    final int size;
    const FieldSpec(this.type, this.size);
}}

Uint8List encodeInt(int value, int size) {{
    if (value < 0) {{
        throw RangeError('Negative integers are not supported');
    }}

    if (size < 8 && value >= (1 << (size * 8))) {{
        throw RangeError('Integer does not fit in $size bytes');
    }}

    return Uint8List.fromList(
        List.generate(size, (i) => (value >> (i * 8)) & 0xff),
    );
}}

int decodeInt(List<int> bytes) {{
    var value = 0;
    for (var i = bytes.length - 1; i >= 0; i--) value = (value << 8) | bytes[i];
    return value;
}}

class MessageBase {{
    Map<String, FieldSpec> get fields => const {{}};
    Uint8List encode() => Uint8List(0);
    MessageBase decode(List<int> data) => this;
}}

Uint8List encodeString(String value, int size, String name) {{
    final bytes = utf8.encode(value);
    if (bytes.length > size) throw RangeError('Field $name is too long');
    return Uint8List.fromList([...bytes, ...List.filled(size - bytes.length, 0)]);
}}

String decodeString(List<int> data, int offset, int size) {{
    var end = size;
    while (end > 0 && data[offset + end - 1] == 0) end--;
    return utf8.decode(data.sublist(offset, offset + end));
}}

Uint8List encodeFloat(double value, int size) {{
    final data = ByteData(size);
    if (size == 4) data.setFloat32(0, value, Endian.little);
    else if (size == 8) data.setFloat64(0, value, Endian.little);
    else throw FormatException('Invalid float size: $size');
    return data.buffer.asUint8List();
}}

double decodeFloat(List<int> bytes, int offset, int size) {{
    final view = ByteData.sublistView(Uint8List.fromList(bytes.sublist(offset, offset + size)));
    return size == 4 ? view.getFloat32(0, Endian.little) : view.getFloat64(0, Endian.little);
}}

{class_source}

final Map<int, MessageBase Function()> messageTypeRegistry = {{
    {registry}
}};
'''


if __name__ == "__main__":
    folder = "generated"
    os.makedirs(folder, exist_ok=True)

    generated_data = build_source()

    dart_file_path = os.path.join(folder, "protocol.dart")

    with open(dart_file_path, "w") as f:
        f.write(generated_data)


    # this will generate it at the place that it needs to be so you
    # dont have to move it around from the generated folder

    dart_file_path = os.path.join("app", "lib", "network", "protocol.dart")
    with open(dart_file_path, "w") as f:
        f.write(generated_data)
