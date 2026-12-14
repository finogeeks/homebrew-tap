"""Recompress a verified release archive without changing its tar payload.

Requires Python 3.14 or later on the package producer only.
"""

import argparse
from compression import zstd
import gzip
import hashlib
import json
from pathlib import Path


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--sha256", required=True)
    args = parser.parse_args()

    source_sha256 = digest(args.source)
    if source_sha256 != args.sha256:
        raise SystemExit(f"Source SHA-256 mismatch: {source_sha256}")

    tar_digest = hashlib.sha256()
    with zstd.open(args.source, "rb") as source:
        with args.output.open("xb") as output:
            with gzip.GzipFile(filename="", mode="wb", fileobj=output, mtime=0) as packed:
                while chunk := source.read(1024 * 1024):
                    tar_digest.update(chunk)
                    packed.write(chunk)

    with gzip.open(args.output, "rb") as unpacked:
        roundtrip = hashlib.file_digest(unpacked, "sha256").hexdigest()
    if roundtrip != tar_digest.hexdigest():
        raise SystemExit("Repacked archive changed the tar payload")

    print(json.dumps({
        "source": args.source.name,
        "source_sha256": source_sha256,
        "output": args.output.name,
        "output_sha256": digest(args.output),
        "tar_sha256": roundtrip,
        "tar_payload_identical": True,
    }))


if __name__ == "__main__":
    main()
