#!/usr/bin/env python3
"""Remove camera metadata (EXIF, GPS location, XMP, IPTC, comments, text chunks) from photos.

Works on the file bytes directly, so the compressed image data is untouched: no re-encoding and
no quality loss. Color profiles (ICC) are kept, since they only describe how to show the colors.
Photos that rely on an EXIF rotation flag are reported and left alone, because dropping the flag
would display them rotated.

Run from the repo root before adding new photos to the site:
    python3 scripts/strip_metadata.py            # every photo under assets/
    python3 scripts/strip_metadata.py FILE ...   # specific files
"""
import os
import struct
import sys

# JPEG segments to drop: APP1 (EXIF/XMP), APP3-APP13 (incl. APP13 Photoshop/IPTC), APP15, COM.
# Kept: APP0 (JFIF), APP2 (ICC color profile), APP14 (Adobe color transform, needed to decode).
JPEG_DROP = {0xE1} | set(range(0xE3, 0xEE)) | {0xEF, 0xFE}
# PNG chunks to drop: text, timestamps, and embedded EXIF.
PNG_DROP = {b"tEXt", b"zTXt", b"iTXt", b"tIME", b"eXIf"}


def exif_orientation(app1):
    """Return the EXIF orientation value from an APP1 payload, or 1 if absent."""
    if not app1.startswith(b"Exif\x00\x00"):
        return 1
    tiff = app1[6:]
    endian = "<" if tiff[:2] == b"II" else ">"
    (ifd,) = struct.unpack(endian + "I", tiff[4:8])
    (count,) = struct.unpack(endian + "H", tiff[ifd:ifd + 2])
    for i in range(count):
        tag, _, _, value = struct.unpack(endian + "HHIH", tiff[ifd + 2 + 12 * i: ifd + 12 + 12 * i])
        if tag == 0x0112:
            return value
    return 1


def strip_jpeg(data):
    if data[:2] != b"\xff\xd8":
        raise ValueError("not a JPEG")
    out, i = [data[:2]], 2
    while i < len(data):
        if data[i] != 0xFF:
            raise ValueError(f"bad marker at byte {i}")
        marker = data[i + 1]
        if marker == 0xDA:  # start of scan: the rest is image data
            out.append(data[i:])
            break
        (length,) = struct.unpack(">H", data[i + 2:i + 4])
        segment = data[i:i + 2 + length]
        if marker == 0xE1 and exif_orientation(segment[4:]) != 1:
            return None  # needs its rotation flag; leave the file alone
        if marker not in JPEG_DROP:
            out.append(segment)
        i += 2 + length
    return b"".join(out)


def strip_png(data):
    if data[:8] != b"\x89PNG\r\n\x1a\n":
        raise ValueError("not a PNG")
    out, i = [data[:8]], 8
    while i < len(data):
        (length,) = struct.unpack(">I", data[i:i + 4])
        kind = data[i + 4:i + 8]
        chunk = data[i:i + 12 + length]
        if kind not in PNG_DROP:
            out.append(chunk)
        i += 12 + length
    return b"".join(out)


def photos():
    for root, dirs, files in os.walk("assets"):
        dirs.sort()
        for name in sorted(files):
            if name.lower().endswith((".jpg", ".jpeg", ".png")):
                yield os.path.join(root, name)


def main(paths):
    changed = 0
    for path in paths:
        with open(path, "rb") as f:
            data = f.read()
        stripped = strip_png(data) if path.lower().endswith(".png") else strip_jpeg(data)
        if stripped is None:
            print(f"skipped (uses an EXIF rotation flag): {path}")
        elif stripped != data:
            with open(path, "wb") as f:
                f.write(stripped)
            changed += 1
            print(f"stripped {len(data) - len(stripped):>7} bytes: {path}")
    print(f"{changed} file(s) changed")


if __name__ == "__main__":
    main(sys.argv[1:] or list(photos()))
