#!/bin/bash
# ============================================================
# SDM Documentation Generator  (no Java required)
# Uses the PlantUML public web server to render diagrams.
# Requirements: Python 3 + internet access
# Usage: bash generate_all.sh
# ============================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "======================================"
echo " SDM Documentation Generator"
echo " (PlantUML web server - no Java needed)"
echo "======================================"

# ---- 1. Check Python ----
if ! command -v python3 &>/dev/null; then
  echo "[ERROR] Python 3 not found. Please install Python 3."
  exit 1
fi
echo "[OK] Python 3 found: $(python3 --version)"

# ---- 2. Create directory structure ----
for ch in chapter1 chapter2 chapter3; do
  mkdir -p "$SCRIPT_DIR/$ch/diagrams"
  mkdir -p "$SCRIPT_DIR/$ch/images"
done

# ---- 3. Write PlantUML source files ----
echo ""
echo "[STEP 1/3] Writing PlantUML sources..."
bash "$SCRIPT_DIR/write_puml.sh"

# ---- 4. Render diagrams via PlantUML web server ----
echo ""
echo "[STEP 2/3] Rendering diagrams (requires internet)..."
python3 "$SCRIPT_DIR/render_diagrams.py"

# ---- 5. Generate Markdown files ----
echo ""
echo "[STEP 3/3] Writing Markdown files..."
bash "$SCRIPT_DIR/write_markdown.sh"

echo ""
echo "======================================"
echo " DONE! Open these files:"
echo "  chapter1/chapter1.md"
echo "  chapter2/chapter2.md"
echo "  chapter3/chapter3.md"
echo "======================================"
echo ""
echo " TIP: Install VS Code extension 'Markdown Preview Enhanced'"
echo " then press Ctrl+Shift+V to preview with images."
