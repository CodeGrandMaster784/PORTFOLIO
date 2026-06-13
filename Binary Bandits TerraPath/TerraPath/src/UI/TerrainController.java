package UI;

import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import javax.imageio.ImageIO;
import DSA.TerrainGraph;
import DSA.Node;
import algorithms.AStar;
import algorithms.Dijkstra;
import algorithms.PathResult;
import javafx.application.Platform;
import javafx.embed.swing.SwingFXUtils;
import javafx.scene.control.Button;
import javafx.scene.control.TextArea;
import javafx.scene.image.ImageView;
import javafx.stage.FileChooser;
import javafx.stage.Stage;
import javafx.scene.image.Image;

/**
 * Controller class that bridges the UI and the backend logic. Handles map
 * loading, pathfinding, heatmap generation, and path classification. All heavy
 * computation runs on background threads to keep the UI responsive.
 */
public class TerrainController {
	// UI components
	private ImageView mapImageView;
	private TextArea activityLog;
	// File handling
	private File selectedFile;
	private BufferedImage currentImage;
	// Graph building settings
	private int blockSize = 8;
	// UI buttons (for enable/disable control)
	private Button shortestPathBtn;
	private Button classifyPathBtn;
	private Button heatmapBtn;
	// Cached results for classification
	private PathResult lastPathResult;
	private TerrainGraph lastGraph;

	public TerrainController(ImageView mapImageView, TextArea activityLog, Button shortestPathBtn,
			Button classifyPathBtn, Button heatmapBtn) {
		this.mapImageView = mapImageView;
		this.activityLog = activityLog;
		this.shortestPathBtn = shortestPathBtn;
		this.classifyPathBtn = classifyPathBtn;
		this.heatmapBtn = heatmapBtn;
	}

	// Map Selection & Display

	// Open file chooser and load selected image
	public void selectMap(Stage stage) {
		FileChooser fileChooser = new FileChooser();
		fileChooser.setTitle("Select Image");
		FileChooser.ExtensionFilter filter = new FileChooser.ExtensionFilter("Image Files", "*.png", "*.jpg", "*.jpeg");
		fileChooser.getExtensionFilters().add(filter);
		selectedFile = fileChooser.showOpenDialog(stage);
		if (selectedFile != null) {
			try {
				currentImage = ImageIO.read(selectedFile);
				appendActivityLog(selectedFile.getName() + " was loaded");
			} catch (IOException e) {
				appendActivityLog(" Failed to read image: " + e.getMessage());
			}
		} else {
			appendActivityLog("No file was selected");
		}
	}

	// Render the current image to the ImageView
	public void displayMap() {
		if (selectedFile == null) {
			appendActivityLog("No file was selected. Please select a map first");
		} else if (currentImage == null) {
			appendActivityLog("Image data not loaded. Please re-select the map");
		} else {
			// Convert BufferedImage to JavaFX Image and display
			Image img = SwingFXUtils.toFXImage(currentImage, null);
			mapImageView.setImage(img);
			appendActivityLog(selectedFile.getName() + " has been displayed");
		}
	}

	// Reload original image from file, discarding all overlays
	public void clearMap() {
		if (selectedFile == null) {
			appendActivityLog("No map loaded to clear");
			return;
		}
		try {
			currentImage = javax.imageio.ImageIO.read(selectedFile);
			Image img = SwingFXUtils.toFXImage(currentImage, null);
			mapImageView.setImage(img);
			appendActivityLog("Map cleared and reloaded from file");
		} catch (java.io.IOException e) {
			appendActivityLog(" Could not reload image: " + e.getMessage());
		}
	}

	// Heatmap

	/**
	 * Builds the terrain graph and paints each block with a semi-transparent colour
	 * representing its classified terrain type. Runs on a background thread.
	 */
	public void drawHeatmap() {
		if (currentImage == null) {
			appendActivityLog("\u274E Please load and display a map first");
			return;
		}

		heatmapBtn.setDisable(true);
		appendActivityLog("\u23F3 Building terrain heatmap...");

		Thread thread = new Thread(() -> {
			try {
				// Build graph and get statistics
				TerrainGraph graph = new TerrainGraph(currentImage, blockSize, blockSize);
				String stats = graph.getTerrainStats();

				// Create a copy of the current image to draw on
				BufferedImage heatmap = new BufferedImage(currentImage.getWidth(), currentImage.getHeight(),
						currentImage.getType());
				heatmap.getGraphics().drawImage(currentImage, 0, 0, null);

				// Blend terrain colors over each block
				for (int i = 0; i < graph.getNodes().size(); i++) {
					DSA.Node n = graph.getNodes().get(i);
					int argb = terrainToARGB(n.getTerrainType());
					int px = n.getX() * blockSize;
					int py = n.getY() * blockSize;

					for (int dx = 0; dx < blockSize; dx++) {
						for (int dy = 0; dy < blockSize; dy++) {
							int x = px + dx;
							int y = py + dy;
							if (x < heatmap.getWidth() && y < heatmap.getHeight()) {
								int orig = heatmap.getRGB(x, y);
								heatmap.setRGB(x, y, blendARGB(orig, argb, 0.45f));
							}
						}
					}
				}

				// Update the display on the JavaFX thread
				currentImage = heatmap;
				Image updated = SwingFXUtils.toFXImage(currentImage, null);

				Platform.runLater(() -> {
					mapImageView.setImage(updated);
					appendActivityLog(stats);
					appendActivityLog("\u2611\uFE0F Heatmap drawn!");
					heatmapBtn.setDisable(false);
				});

			} catch (Exception e) {
				Platform.runLater(() -> {
					appendActivityLog("\u274E Heatmap failed: " + e.getMessage());
					heatmapBtn.setDisable(false);
				});
			}
		});

		thread.setDaemon(true);
		thread.start();
	}

	// Map terrain type to ARGB color with alpha blending
	private int terrainToARGB(model.TerrainType type) {
		switch (type) {
		case WATER:
			return (180 << 24) | 0x1E90FF; // Dodger blue
		case BUILDING:
			return (180 << 24) | 0x808080; // Gray
		case ROAD:
			return (180 << 24) | 0x505050; // Dark gray
		case ROCKY:
			return (180 << 24) | 0x8B7765; // Brown-grey
		case UNKNOWN:
			return (180 << 24) | 0xFFFFFF; // White
		case TALL_VEGETATION:
			return (180 << 24) | 0x228B22; // Forest green
		case SAND:
			return (180 << 24) | 0xEECBAD; // Pale sand
		case LOW_VEGETATION:
			return (180 << 24) | 0x7CFC00; // Lawn green
		case BARE_SOIL:
			return (180 << 24) | 0xD2B48C; // Tan
		case CLEAR_PATH:
			return (180 << 24) | 0xDEB887; // Light tan
		default:
			return (180 << 24) | 0xFFFFFF; // White
		}
	}

	// Blend two ARGB colors with given alpha factor
	private int blendARGB(int base, int overlay, float alpha) {
		int br = (base >> 16) & 0xFF;
		int bg = (base >> 8) & 0xFF;
		int bb = base & 0xFF;
		int or = (overlay >> 16) & 0xFF;
		int og = (overlay >> 8) & 0xFF;
		int ob = overlay & 0xFF;
		int r = (int) (br * (1 - alpha) + or * alpha);
		int g = (int) (bg * (1 - alpha) + og * alpha);
		int b = (int) (bb * (1 - alpha) + ob * alpha);
		return 0xFF000000 | (r << 16) | (g << 8) | b;
	}

	// Pathfinding

	/**
	 * Builds the terrain graph and runs Dijkstra or A* to find the optimal path.
	 * Draws the path on the map and stores the result for classification.
	 */
	public void runPathFinding(int startPixelX, int startPixelY, int endX, int endY, String algo) {
		if (selectedFile == null) {
			appendActivityLog("There was no map selected");
			Platform.runLater(() -> shortestPathBtn.setDisable(false));
			return;
		}

		appendActivityLog("Pathfinding started, please wait...");

		Thread thread = new Thread(() -> {
			try {
				Platform.runLater(() -> appendActivityLog("Building graph..."));
				TerrainGraph graph = new TerrainGraph(currentImage, blockSize, blockSize);
				String stats = graph.getTerrainStats();
				Platform.runLater(() -> appendActivityLog(stats));

				Platform.runLater(() -> appendActivityLog("Graph built! Running " + algo + "..."));

				// Convert pixel coordinates to grid coordinates
				int[] startingPosition = graph.pixelToGrid(startPixelX, startPixelY);
				int[] endingPosition = graph.pixelToGrid(endX, endY);

				Node start = graph.getNodeAtGrid(startingPosition[0], startingPosition[1]);
				Node end = graph.getNodeAtGrid(endingPosition[0], endingPosition[1]);

				if (start == null || end == null) {
					Platform.runLater(() -> {
						appendActivityLog("Please select a valid start and end position");
						shortestPathBtn.setDisable(false);
					});
					return;
				}

				// Run selected algorithm
				PathResult result;
				if ("A*".equals(algo)) {
					AStar astar = new AStar();
					result = astar.findPath(graph, start, end);
				} else {
					Dijkstra d = new Dijkstra();
					result = d.findPath(graph, start, end);
				}

				// Store for classification
				this.lastPathResult = result;
				this.lastGraph = graph;

				Platform.runLater(() -> {
					if (result.pathFound()) {
						appendActivityLog(result.toString());

						// Copy image, draw path, update display
						BufferedImage temp = new BufferedImage(currentImage.getWidth(), currentImage.getHeight(),
								currentImage.getType());
						temp.getGraphics().drawImage(currentImage, 0, 0, null);
						drawPathPixels(temp, result);
						currentImage = temp;

						Image updatedImage = SwingFXUtils.toFXImage(currentImage, null);
						mapImageView.setImage(updatedImage);

						String pathColor = "A*".equals(result.algorithmUsed) ? "Red" : "Orange";
						appendActivityLog("Path drawn! " + pathColor + " = " + result.algorithmUsed + " path");
					} else {
						appendActivityLog("No path found — blocked by water");
					}
					shortestPathBtn.setDisable(false);
				});

			} catch (Exception e) {
				Platform.runLater(() -> {
					appendActivityLog("Pathfinding could not be completed: " + e.getMessage());
					shortestPathBtn.setDisable(false);
				});
			}
		});

		thread.setDaemon(true);
		thread.start();
	}

	// Paint path pixels: red for A*, orange for Dijkstra
	private void drawPathPixels(BufferedImage image, PathResult result) {
		int color = "A*".equals(result.algorithmUsed) ? 0xFFFF0000 : 0xFFFF8C00;
		for (int i = 0; i < result.path.size(); i++) {
			Node n = result.path.get(i);
			int x = n.getX() * blockSize;
			int y = n.getY() * blockSize;

			for (int dx = 0; dx < blockSize; dx++) {
				for (int dy = 0; dy < blockSize; dy++) {
					int px = x + dx;
					int py = y + dy;
					if (px < image.getWidth() && py < image.getHeight()) {
						image.setRGB(px, py, color);
					}
				}
			}
		}
	}

	// Markers

	// Draw green circle at start position
	public void markStart(int pixelX, int pixelY) {
		if (currentImage == null)
			return;
		drawMarker(pixelX, pixelY, 0xFF00FF00);
		updateMapDisplay();
	}

	// Draw red circle at end position
	public void markEnd(int pixelX, int pixelY) {
		if (currentImage == null)
			return;
		drawMarker(pixelX, pixelY, 0xFFFF0000);
		updateMapDisplay();
	}

	// Draw filled circle marker on the image
	private void drawMarker(int cx, int cy, int color) {
		int radius = 5;
		for (int dx = -radius; dx <= radius; dx++) {
			for (int dy = -radius; dy <= radius; dy++) {
				if (dx * dx + dy * dy <= radius * radius) {
					int px = cx + dx;
					int py = cy + dy;
					if (px >= 0 && px < currentImage.getWidth() && py >= 0 && py < currentImage.getHeight()) {
						currentImage.setRGB(px, py, color);
					}
				}
			}
		}
	}

	// Convert current image to JavaFX format and display
	private void updateMapDisplay() {
		Image img = SwingFXUtils.toFXImage(currentImage, null);
		mapImageView.setImage(img);
	}

	// Classification

	/**
	 * Analyzes the Stored path result and displays terrain composition metrics.
	 * Requires pathfinding to have been run first.
	 */
	public void runClassification() {
		if (lastPathResult == null || !lastPathResult.pathFound()) {
			appendActivityLog("No path found yet. Run pathfinding first.");
			classifyPathBtn.setDisable(false);
			return;
		}

		appendActivityLog("=== PATH CLASSIFICATION ===");

		double totalTerrainCost = 0;
		int steps = lastPathResult.pathLength();

		// Sum the terrain costs of each node in the path
		for (int i = 0; i < lastPathResult.path.size(); i++) {
			totalTerrainCost += lastPathResult.path.get(i).getBaseCost();
		}

		double avgTerrainCost = steps > 0 ? totalTerrainCost / steps : 0;

		appendActivityLog("Algorithm: " + lastPathResult.algorithmUsed);
		appendActivityLog("Total cost: " + String.format("%.2f", lastPathResult.totalCost));
		appendActivityLog("Steps: " + steps);
		appendActivityLog("Avg terrain cost: " + String.format("%.2f", avgTerrainCost));

		classifyPathBtn.setDisable(false);
	}

	// Logging

	private void appendActivityLog(String msg) {
		activityLog.appendText(msg + "\n");
	}
}