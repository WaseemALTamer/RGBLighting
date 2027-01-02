import os
import json
import shutil
from pathlib import Path


# this script lives in the "protocol" folder, so the repo root
# is one level up. every path in config.json is resolved from
# the repo root so it doesn't matter where you run this from.
BASE_DIR = Path(__file__).resolve().parent
ROOT_DIR = BASE_DIR.parent


def load_config():
    """Load configuration from config.json"""
    config_path = BASE_DIR / "config.json"
    with open(config_path, "r") as f:
        return json.load(f)


def resolve(path):
    """Resolve a config path against the repo root"""
    return str(ROOT_DIR / path)


def generate_all():
    """Generate all protocol files based on config.json"""
    config = load_config()

    generated_folder = resolve(config.get("generated_folder", "generated"))
    os.makedirs(generated_folder, exist_ok=True)

    outputs = config.get("outputs", {})

    # Generate JavaScript
    if "genearte_js" in outputs:
        import genearte_js
        js_content = genearte_js.generated_js

        # Write to generated folder
        js_path = os.path.join(generated_folder, "protocol.js")
        with open(js_path, "w") as f:
            f.write(js_content)

        # Write to target locations
        for target in outputs["genearte_js"]:
            target_path = os.path.join(resolve(target), "protocol.js")
            os.makedirs(os.path.dirname(target_path), exist_ok=True)
            with open(target_path, "w") as f:
                f.write(js_content)

        print("✓ Generated JavaScript files")

    # Generate Dart
    if "generate_dart" in outputs:
        import generate_dart
        dart_content = generate_dart.build_source()

        # Write to generated folder
        dart_path = os.path.join(generated_folder, "protocol.dart")
        with open(dart_path, "w") as f:
            f.write(dart_content)

        # Write to target locations
        for target in outputs["generate_dart"]:
            target_path = os.path.join(resolve(target), "protocol.dart")
            os.makedirs(os.path.dirname(target_path), exist_ok=True)
            with open(target_path, "w") as f:
                f.write(dart_content)

        print("✓ Generated Dart files")

    # Generate C
    if "generate_c" in outputs:
        import generate_c
        header_content = generate_c.generated_h
        impl_content = generate_c.generated_c

        # Write to generated folder
        header_path = os.path.join(generated_folder, "protocol.h")
        impl_path = os.path.join(generated_folder, "protocol.c")
        py_copy_path = os.path.join(generated_folder, "protocol.py")

        with open(header_path, "w") as f:
            f.write(header_content)
        with open(impl_path, "w") as f:
            f.write(impl_content)

        # Copy protocol.py to generated folder
        protocol_src = BASE_DIR / "protocol.py"
        shutil.copy(protocol_src, py_copy_path)

        # Write to target locations
        # generate_c produces two files (header + implementation),
        # each target folder in the config gets its own pair
        for target in outputs["generate_c"]:
            header_path = os.path.join(resolve(target), "protocol.h")
            impl_path = os.path.join(resolve(target), "protocol.c")
            os.makedirs(os.path.dirname(header_path), exist_ok=True)

            with open(header_path, "w") as f:
                f.write(header_content)
            with open(impl_path, "w") as f:
                f.write(impl_content)

        print("✓ Generated C files")

    # Generate C++ Event Handler
    if "generate_event_handler_embeded_cpp" in outputs:
        import generate_event_handler_embeded_cpp
        header_content = generate_event_handler_embeded_cpp.generated_h
        impl_content = generate_event_handler_embeded_cpp.generated_c

        # Write to generated folder
        header_path = os.path.join(generated_folder, "protocol_event_dispatcher.h")
        impl_path = os.path.join(generated_folder, "protocol_event_dispatcher.cpp")

        with open(header_path, "w") as f:
            f.write(header_content)
        with open(impl_path, "w") as f:
            f.write(impl_content)

        # Write to target locations
        for target in outputs["generate_event_handler_embeded_cpp"]:
            header_path = os.path.join(resolve(target), "protocol_event_dispatcher.h")
            impl_path = os.path.join(resolve(target), "protocol_event_dispatcher.cpp")
            os.makedirs(os.path.dirname(header_path), exist_ok=True)

            with open(header_path, "w") as f:
                f.write(header_content)
            with open(impl_path, "w") as f:
                f.write(impl_content)

        print("✓ Generated C++ Event Handler files")

    print("\n✓ All protocol files generated successfully!")


if __name__ == "__main__":
    generate_all()