#!/usr/bin/env python3
"""
render_diagrams.py
Encodes every .puml file and downloads the PNG from the PlantUML public server.
No Java required. Requires: Python 3 + internet access.
"""
import base64, zlib, urllib.request, urllib.error, os, sys, time

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))

# PlantUML custom base64 alphabet
_STD  = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/="
_PUML = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_"
_MAP  = {c: _PUML[i] for i, c in enumerate(_STD[:-1])}

def encode_puml(text: str) -> str:
    compressed = zlib.compress(text.encode("utf-8"), 9)
    b64 = base64.b64encode(compressed).decode("ascii")
    return "".join(_MAP.get(c, "") for c in b64)

def download_png(puml_text: str, out_path: str, retries: int = 3) -> bool:
    code = encode_puml(puml_text)
    url  = f"https://www.plantuml.com/plantuml/png/{code}"
    for attempt in range(1, retries + 1):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "sdm-docgen/1.0"})
            with urllib.request.urlopen(req, timeout=20) as resp:
                data = resp.read()
            if data[:4] == b"\x89PNG":          # valid PNG check
                os.makedirs(os.path.dirname(out_path), exist_ok=True)
                with open(out_path, "wb") as f:
                    f.write(data)
                return True
            else:
                print(f"  [WARN] Got non-PNG response for {os.path.basename(out_path)}")
        except urllib.error.URLError as e:
            print(f"  [WARN] Attempt {attempt}/{retries} failed: {e}")
            time.sleep(1)
    return False

def main():
    found = []
    for root, _, files in os.walk(SCRIPT_DIR):
        for fname in files:
            if fname.endswith(".puml"):
                found.append(os.path.join(root, fname))
    found.sort()

    if not found:
        print("[ERROR] No .puml files found. Run write_puml.sh first.")
        sys.exit(1)

    ok = 0
    fail = 0
    for puml_path in found:
        chapter_dir = os.path.dirname(os.path.dirname(puml_path))   # e.g. ./chapter1
        img_name    = os.path.splitext(os.path.basename(puml_path))[0] + ".png"
        out_path    = os.path.join(chapter_dir, "images", img_name)

        with open(puml_path, "r", encoding="utf-8") as f:
            text = f.read()

        print(f"  Rendering {os.path.basename(puml_path)} ...", end=" ", flush=True)
        if download_png(text, out_path):
            print("OK")
            ok += 1
        else:
            print("FAILED (see below)")
            fail += 1

    print(f"\n  {ok} rendered, {fail} failed.")
    if fail:
        print("\n  [HINT] If download fails, open the .puml files in VS Code with the")
        print("  PlantUML extension (Alt+D) to preview and export images manually.")
    sys.exit(0 if fail == 0 else 1)

if __name__ == "__main__":
    main()
