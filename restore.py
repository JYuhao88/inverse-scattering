"""Read a private checkpoint archive. No network access, no checkout, no tar extraction."""
from pathlib import Path
from hashlib import sha256
from functools import lru_cache
import argparse, gzip, json, zipfile, zlib

ROOT = Path(__file__).resolve().parent
with gzip.open(ROOT / "index.json.gz", "rt") as f:
    db = json.load(f)
packs = [zipfile.ZipFile(ROOT / name) for name in db["parts"]]

def check(data, expected, name):
    if sha256(data).hexdigest() != expected:
        raise ValueError(f"Checksum mismatch for {name}")

@lru_cache(maxsize=None)
def chunk(i):
    part, digest = db["chunks"][i]
    data = packs[part].read(str(i))
    check(data, digest, str(i))
    return data

def save(out, rel, data):
    path = Path(rel)
    if path.is_absolute() or ".." in path.parts:
        raise ValueError(rel)
    if out is not None:
        target = out / path
        target.parent.mkdir(exist_ok=True, parents=True)
        with target.open("xb") as f:
            f.write(data)

def restore(name, out=None, exact=False):
    record = db["records"][name]
    expected = {}
    for line in chunk(record["SHA256SUMS"]).decode().splitlines():
        digest, rel = line.split(maxsplit=1)
        expected[rel.lstrip("*")] = digest
    for rel, item in record.items():
        if rel == "new.tar.gz":
            raw = b"".join(map(chunk, item["seq"]))
            check(raw, item["tar"], name + "/new.tar")
            if item["gzip"] != expected[rel]:
                raise ValueError(name + " manifest")
            if not exact and out is None:
                continue
            data = bytes.fromhex(item["header"]) + zlib.compress(raw, 6)[2:-4]
            data += zlib.crc32(raw).to_bytes(4, "little") + len(raw).to_bytes(4, "little")
            if sha256(data).hexdigest() != item["gzip"] and not exact:
                print("Different zlib encoding, writing verified uncompressed new.tar instead.")
                save(out, "new.tar", raw)
                continue
            check(data, item["gzip"], name)
        else:
            data = chunk(item)
            if rel in expected:
                check(data, expected[rel], rel)
        save(out, rel, data)

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("name", help="verify, extras, or one ID from checkpoints.txt")
    ap.add_argument("destination", nargs="?", type=Path, help="new directory")
    ap.add_argument("--exact", action="store_true", help="require original gzip byte encoding")
    args = ap.parse_args()
    if args.name == "verify":
        if args.destination:
            ap.error("verify takes no destination")
        for i in range(len(db["chunks"])):
            chunk(i)
        for name in db["records"]:
            restore(name, exact=args.exact)
        print("Verified", len(db["records"]), "checkpoints and", len(db["extra"]), "extra files")
    else:
        if not args.destination or args.name not in [*db["records"], "extras"]:
            ap.error("specify a valid ID and an unused destination")
        args.destination.mkdir(parents=True, exist_ok=False)
        if args.name == "extras":
            for rel, i in db["extra"].items():
                save(args.destination, rel, chunk(i))
        else:
            restore(args.name, args.destination, args.exact)
