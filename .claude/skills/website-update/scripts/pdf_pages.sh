#!/bin/bash
# Render the first pages of a paper PDF to PNG images (white background) so a figure can be cropped.
#   pdf_pages.sh <paper.pdf> <outdir> [num_pages=4] [size_px=2400]
# Writes <outdir>/p1.png, p2.png, ... (size_px is the longer side). macOS only (uses qlmanage).
# Crop afterwards with:  sips -c <height> <width> --cropOffset <y> <x> in.png --out out.png
set -euo pipefail

pdf="${1:?usage: pdf_pages.sh <paper.pdf> <outdir> [num_pages] [size_px]}"
out="${2:?usage: pdf_pages.sh <paper.pdf> <outdir> [num_pages] [size_px]}"
pages="${3:-4}"
size="${4:-2400}"

mkdir -p "$out"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

# pypdf splits the PDF into single pages; install it into a throwaway folder if it is not available.
if ! python3 -I -c "import pypdf" 2>/dev/null; then
  python3 -m pip install --quiet --disable-pip-version-check --target "$work/py" pypdf >/dev/null
fi

python3 -I - "$pdf" "$work" "$pages" <<'EOF'
import sys
sys.path.insert(0, sys.argv[2] + "/py")
from pypdf import PdfReader, PdfWriter
reader = PdfReader(sys.argv[1])
n = min(int(sys.argv[3]), len(reader.pages))
for i in range(n):
    w = PdfWriter()
    w.add_page(reader.pages[i])
    with open(f"{sys.argv[2]}/p{i+1}.pdf", "wb") as f:
        w.write(f)
print(f"{len(reader.pages)} pages in PDF; rendering {n}")
EOF

for f in "$work"/p*.pdf; do
  name="$(basename "$f" .pdf)"
  qlmanage -t -s "$size" -o "$work" "$f" >/dev/null 2>&1
  mv "$work/$name.pdf.png" "$out/$name.png"
  dims="$(sips -g pixelWidth -g pixelHeight "$out/$name.png" | awk '/pixel/ {print $2}' | paste -sd x -)"
  echo "$out/$name.png ($dims)"
done
