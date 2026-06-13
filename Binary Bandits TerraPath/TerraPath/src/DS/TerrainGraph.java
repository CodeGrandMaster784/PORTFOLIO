package DSA;

import java.awt.image.BufferedImage;

import Classification.TerrainClassifier;
import model.TerrainType;

public class TerrainGraph extends Graph {

	// Image processing constants
	private static final int DEFAULT_BLOCK_SIZE = 1;
	private static final int DEFAULT_CONNECTIVITY = 8;

	// Source image dimensions
	private int imageWidth;
	private int imageHeight;
	private int blockSize;
	private int connectivity;

	// Terrain classification helper
	private TerrainClassifier classifier;

	/**
	 * Default Constructor
	 */
	public TerrainGraph(BufferedImage image) {
		// Call this(image, DEFAULT_BLOCK_SIZE, CONNECTIVITY)
		this(image, DEFAULT_BLOCK_SIZE, DEFAULT_CONNECTIVITY);
	}

	/**
	 * Constructor with block size and connectivity
	 */
	public TerrainGraph(BufferedImage image, int blockSize, int connectivity) {
		super();
		this.blockSize = blockSize;
		this.imageWidth = image.getWidth();
		this.imageHeight = image.getHeight();
		this.classifier = new TerrainClassifier();
		this.connectivity = connectivity;

		buildGraph(image);
	}

	/**
	 * Method to build the graph from image
	 */
	private void buildGraph(BufferedImage image) {
		// Debugging(in case)
		// System.out.println("Creating nodes...");
		createNodes(image);
		// System.out.println("Done creating nodes: " + getNodeCount());

		// System.out.println("Connecting nodes...");
		connectNodes();
		// System.out.println("Done connecting. Edges: " + getEdgeCount());
	}

	/**
	 * Create nodes from image pixels/blocks
	 */
	private void createNodes(BufferedImage image) {
		// Calculate grid dimensions
		int gridWidth = imageWidth / blockSize;
		int gridHeight = imageHeight / blockSize;
		// System.out.println("Grid: " + gridWidth + "x" + gridHeight);

		// Loop through grid
		for (int y = 0; y < gridHeight; y++) {
			// if (y % 10 == 0)
			// System.out.println("Row " + y + "/" + gridHeight);
			for (int x = 0; x < gridWidth; x++) {
				// Calculate pixel start position for this block
				int startX = x * blockSize;
				int startY = y * blockSize;

				// Get average color for this block
				int avgRGB = getBlockColor(image, startX, startY);

				// Classify terrain type
				TerrainType terrain = classifier.classify(avgRGB);

				// Water is impassable — don't add it as a node at all
				if (terrain == TerrainType.WATER) {
					continue;
				}

				// Calculate traversal cost
				double cost = calculateCost(terrain);

				// Create Node and add to graph
				Node node = new Node(x, y, cost);
				node.setTerrainType(terrain);
				addNode(node);
			}
		}
	}

	/**
	 * Connect nodes to their neighbors
	 */
	private void connectNodes() {
		int gridWidth = getGridWidth();
		int gridHeight = getGridHeight();
		int[][] directions = getNeighborDirections();

		for (int y = 0; y < gridHeight; y++) {
			for (int x = 0; x < gridWidth; x++) {
				Node current = getNode(x, y);

				if (current == null)
					continue;

				for (int[] dir : directions) {
					int nx = x + dir[0];
					int ny = y + dir[1];

					if (nx >= 0 && nx < gridWidth && ny >= 0 && ny < gridHeight) {
						// Only add edge once for undirected graph
						if (nx > x || (nx == x && ny > y)) {
							Node neighbor = getNode(nx, ny);
							if (neighbor != null) {
								double weight = calculateEdgeWeight(current, neighbor);
								addEdge(current, neighbor, weight);
							}
						}
					}
				}
			}
		}
	}

	/**
	 * Get average color of a block of pixels
	 */
	private int getBlockColor(BufferedImage image, int startX, int startY) {
		// Sum RGB values for all pixels in block
		int rSum = 0;
		int gSum = 0;
		int bSum = 0;
		int count = 0;

		for (int dx = 0; dx < blockSize; dx++) {
			for (int dy = 0; dy < blockSize; dy++) {

				if ((startX + dx) < imageWidth && (dy + startY) < imageHeight) {
					int rgb = image.getRGB(startX + dx, startY + dy);

					int r = (rgb >> 16) & 0xFF;
					int g = (rgb >> 8) & 0xFF;
					int b = rgb & 0xFF;

					rSum += r;
					gSum += g;
					bSum += b;
					count++;
				}

			}

		}

		if (count == 0) {
			return 0;
		}

		int avgR = rSum / count;
		int avgG = gSum / count;
		int avgB = bSum / count;
		int avgRGB = (avgR << 16) | (avgG << 8) | avgB;

		// Return average RGB as single int
		return avgRGB;

	}

	/**
	 * Calculate traversal cost for a node
	 */
	private double calculateCost(TerrainType terrain) {
		// Return terrain.getCost()
		// Could add modifiers based on other factors
		return terrain.getCost();
	}

	/**
	 * Get node at grid coordinates (converted from pixel)
	 */
	public Node getNodeAtGrid(int gridX, int gridY) {
		// Convert grid coordinates to graph coordinates
		return super.getNode(gridX, gridY);
	}

	/**
	 * Convert pixel coordinates to grid coordinates
	 */
	public int[] pixelToGrid(int pixelX, int pixelY) {
		return new int[] { pixelX / blockSize, pixelY / blockSize };
	}

	/**
	 * Get the grid dimensions
	 */
	public int getGridWidth() {
		// Return imageWidth / blockSize
		return this.imageWidth / this.blockSize;
	}

	public int getGridHeight() {
		// Return imageHeight / blockSize
		return this.imageHeight / this.blockSize;
	}

	/**
	 * Get neighbor directions based on connectivity setting
	 */
	private int[][] getNeighborDirections() {
		// Return array of [dx, dy] pairs
		if (connectivity == 8) {
			return new int[][] { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 1 }, { -1, 1 }, { 1, -1 }, { -1, -1 } };
		}
		// Default 4-directional
		return new int[][] { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } };
	}

	/**
	 * Calculate edge weight between two nodes
	 */
	private double calculateEdgeWeight(Node a, Node b) {
		double baseWeight = (a.getBaseCost() + b.getBaseCost()) / 2.0;

		int dx = Math.abs(a.getX() - b.getX());
		int dy = Math.abs(a.getY() - b.getY());

		// Check if diagonal connection (both dx and dy are 1)
		if (dx == 1 && dy == 1) {
			return baseWeight * Math.sqrt(2); // Multiply by square root 2 for diagonal
		}

		return baseWeight;
	}

	public String getTerrainStats() {
		int water = 0, building = 0, road = 0, rocky = 0, tallVeg = 0, sand = 0, lowVeg = 0, bareSoil = 0,
				clearPath = 0, unknown = 0;

		for (int i = 0; i < getNodes().size(); i++) {
			TerrainType t = getNodes().get(i).getTerrainType();
			switch (t) {
			case WATER:
				water++;
				break;
			case BUILDING:
				building++;
				break;
			case ROAD:
				road++;
				break;
			case ROCKY:
				rocky++;
				break;
			case TALL_VEGETATION:
				tallVeg++;
				break;
			case SAND:
				sand++;
				break;
			case LOW_VEGETATION:
				lowVeg++;
				break;
			case BARE_SOIL:
				bareSoil++;
				break;
			case CLEAR_PATH:
				clearPath++;
				break;
			default:
				unknown++;
				break;
			}
		}

		return String.format(
				"Terrain: %d Water | %d Bldg | %d Road | %d Rocky | %d Forest | %d Sand | %d Grass | %d Soil | %d Path | %d Unk",
				water, building, road, rocky, tallVeg, sand, lowVeg, bareSoil, clearPath, unknown);
	}
}