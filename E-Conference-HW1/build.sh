#!/bin/bash

# Create assets directory if it doesn't exist
mkdir -p assets

# Check if plantuml.jar exists in root, if not download it
if [ ! -f plantuml.jar ]; then
    echo "Downloading PlantUML jar..."
    curl -L -o plantuml.jar https://github.com/plantuml/plantuml/releases/download/v1.2023.10/plantuml-1.2023.10.jar
fi

# Generate PNGs from PUML files
echo "Generating diagrams..."
java -jar plantuml.jar -tpng -o assets diagrams/*.puml

echo "Diagrams generated in assets/ folder."
