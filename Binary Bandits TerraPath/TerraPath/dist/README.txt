TERRAPATH — Smart Terrain Finder
=================================

REQUIREMENTS
- Java 21 JDK or later
- JavaFX SDK 21

HOW TO RUN (Windows)
1. Open Command Prompt
2. Navigate to this folder (dist)
3. Run one of the following:

   Option A — If you have JavaFX SDK at C:\javafx-sdk-21\lib:
   java --module-path "C:\javafx-sdk-21\lib" --add-modules javafx.controls,javafx.swing -jar TerraPath.jar

   Option B — If JavaFX SDK is elsewhere:
   java --module-path "YOUR_PATH\javafx-sdk-21\lib" --add-modules javafx.controls,javafx.swing -jar TerraPath.jar

HOW TO USE
1. Click "Select Map" — choose an aerial/satellite image (.png, .jpg, .jpeg)
2. Click "Display Map" — shows the image
3. Click on the image to set start point (green dot) and end point (red dot)
4. Click "Generate Terrain Heatmap" — classifies terrain and overlays colors
5. Choose algorithm (Dijkstra or A*) from dropdown
6. Click "Show the Optimal Path" — finds and draws the path
7. Click "Classify Path Terrain" — shows path statistics
8. Use "Reset Points" to choose new points, "Clear Map" to reload original

NOTE
- Keep backwork.jpeg in the same folder as TerraPath.jar
- Both files must stay together
- Link to Dataset 
https://www.kaggle.com/datasets/programmer3/aerial-landscapes-dataset
-For the dataset we used the following folders Crop – 800 images Vegetation – 800 images Water – 2,366 images. The other two folders were not used.

