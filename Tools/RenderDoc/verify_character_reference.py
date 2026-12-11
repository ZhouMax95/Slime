"""Compare the Unity capture pass with the actor in the frame 8161 RenderDoc attachments."""
import argparse
import json
import math
import struct
import zlib
from pathlib import Path


def png(path, pixels, width, height):
    def chunk(tag, data):
        return struct.pack(">I", len(data)) + tag + data + struct.pack(">I", zlib.crc32(tag + data))

    stride = width * 3
    rows = b"".join(b"\0" + pixels[start:start + stride] for start in range(0, len(pixels), stride))
    header = struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0)
    path.write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header)
                     + chunk(b"IDAT", zlib.compress(rows)) + chunk(b"IEND", b""))


def display_channel(linear):
    if not math.isfinite(linear):
        return 255
    linear = max(0, min(1, linear))
    return round(255 * (linear * 12.92 if linear <= 0.0031308 else 1.055 * linear ** (1 / 2.4) - 0.055))


def verify(data, flip_unity):
    manifest = json.loads((data / "manifest.json").read_text(encoding="utf-8"))
    recorded = next(snapshot for snapshot in manifest["snapshots"] if snapshot["eid"] == 565)
    width, height = recorded["color"]["width"], recorded["color"]["height"]
    source = (data / recorded["color"]["file"]).read_bytes()
    depth_stencil = (data / recorded["depthStencil"]["file"]).read_bytes()
    unity = (data / "unity_0565.raw").read_bytes()
    if not len(source) == len(unity) == len(depth_stencil) == width * height * 8:
        raise ValueError("Source, depth and Unity attachments must use eight bytes per pixel.")
    bounds = manifest["actorBaseline"].get("bounds")
    if not bounds:
        bounds = [705, 69, 1061, 926]
    x0, y0, x1, y1 = bounds
    x0, y0, x1, y1 = x0 - 20, y0 - 20, x1 + 20, y1 + 20
    preview_width = x1 - x0 + 1
    preview_height = y1 - y0 + 1
    preview = bytearray(preview_width * preview_height * 3)
    expected_preview = bytearray(len(preview))
    source_coverage = unity_coverage = intersection = exact_rgba = within_one = nonfinite = 0
    absolute = [0.0] * 4
    maximum = [0.0] * 4
    zero = bytes(8)
    for y in range(height):
        unity_y = height - 1 - y if flip_unity else y
        for x in range(width):
            pos = (y * width + x) * 8
            other_pos = (unity_y * width + x) * 8
            has_source = depth_stencil[pos + 4] in (6, 7)
            unity_pixel = unity[other_pos:other_pos + 8]
            has_unity = unity_pixel != zero
            source_coverage += has_source
            unity_coverage += has_unity
            source_pixel = source[pos:pos + 8]
            if x0 <= x <= x1 and y0 <= y <= y1:
                display_pos = ((y1 - y) * preview_width + x - x0) * 3
                for present, pixel, image in [(has_unity, unity_pixel, preview),
                                              (has_source, source_pixel, expected_preview)]:
                    rgb = [display_channel(value) for value in struct.unpack_from("<3e", pixel)] if present else [52] * 3
                    image[display_pos:display_pos + 3] = bytes(rgb)
            if not (has_source and has_unity):
                continue
            intersection += 1
            exact_rgba += source_pixel == unity_pixel
            expected = struct.unpack("<4e", source_pixel)
            observed = struct.unpack("<4e", unity_pixel)
            errors = [abs(a - b) for a, b in zip(expected, observed)]
            if not all(math.isfinite(error) for error in errors):
                nonfinite += 1
                continue
            within_one += max(errors[:3]) <= 1 / 255
            for channel, error in enumerate(errors):
                absolute[channel] += error
                maximum[channel] = max(maximum[channel], error)
    measured = max(intersection - nonfinite, 1)
    result = {
        "eventId": 565, "sourceCoverage": source_coverage, "unityCoverage": unity_coverage,
        "intersection": intersection, "sourceOnly": source_coverage - intersection,
        "unityOnly": unity_coverage - intersection, "exactRgba": exact_rgba, "rgbWithin1Over255": within_one,
        "nonfinite": nonfinite, "meanAbsoluteRgba": [value / measured for value in absolute],
        "maxAbsoluteRgba": maximum, "flippedUnityReadback": flip_unity,
    }
    png(data / "unity_character.png", preview, preview_width, preview_height)
    png(data / "renderdoc_character.png", expected_preview, preview_width, preview_height)
    (data / "unity_comparison.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--data", type=Path, default=Path("Logs/RenderDocReferenceCapture"))
    parser.add_argument("--flip-unity", action="store_true", help="Read the Unity attachment in reversed row order.")
    args = parser.parse_args()
    verify(args.data, args.flip_unity)
