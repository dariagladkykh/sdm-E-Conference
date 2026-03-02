# E-Conference Business Analysis Project

## Prerequisites
1. **Java Installed:** Ensure you have Java installed (required for PlantUML). Check by running `java -version` in terminal.
2. **VS Code Extensions:** 
   - Markdown All in One
   - Markdown PDF
   - PlantUML (optional, for editing)

## How to Run

### Step 1: Generate Diagram Images
You need to convert `.puml` files into `.png` images stored in the `assets` folder.

**On Windows:**
1. Open Terminal in VS Code.
2. Run: `.\build.bat`

**On Mac/Linux:**
1. Open Terminal in VS Code.
2. Run: `chmod +x build.sh` (only once)
3. Run: `./build.sh`

*Note: The script will automatically download `plantuml.jar` if it is missing.*

### Step 2: Verify Images
Check the `assets/` folder. You should see:
- `use_case.png`
- `activity_submission.png`
- `activity_review.png`
- `activity_decision.png`
- `domain_model.png`

### Step 3: Generate PDF Report
1. Open `report/HW1_Report.md` in VS Code.
2. Press `F1` (or Ctrl+Shift+P).
3. Type `Markdown PDF: Export (pdf)`.
4. The file `report/HW1_Report.pdf` will be created with all images embedded.

## Submission
Submit the `HW1_Report.pdf` file. You may also include the source files if requested.
