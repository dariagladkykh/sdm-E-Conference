@echo off

:: Create assets directory if it doesn't exist
if not exist "assets" mkdir assets

:: Check if plantuml.jar exists in root, if not download it
if not exist "plantuml.jar" (
    echo Downloading PlantUML jar...
    curl -L -o plantuml.jar https://github.com/plantuml/plantuml/releases/download/v1.2023.10/plantuml-1.2023.10.jar
)

:: Generate PNGs from PUML files
echo Generating diagrams...
java -jar plantuml.jar -tpng -o assets diagrams\*.puml

echo Diagrams generated in assets/ folder.
pause
