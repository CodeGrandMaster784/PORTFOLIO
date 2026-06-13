package model;

/**
 * Enum representing terrain types with associated traversal costs. Ordered from
 * highest cost (impassable) to lowest cost (easiest). Used by the classifier to
 * label graph nodes and determine edge weights.
 */
public enum TerrainType {

	WATER(10.0, "Water"), BUILDING(9.0, "Building"), ROAD(7.0, "Road/Tar"), ROCKY(6.0, "Rocky Terrain"),
	UNKNOWN(5.0, "Unknown"), TALL_VEGETATION(4.0, "Forest"), SAND(3.0, "Sand"), LOW_VEGETATION(2.0, "Grass/Crops"),
	BARE_SOIL(1.5, "Bare Soil"), CLEAR_PATH(1.0, "Clear Path/Dirt Road");

	private final double cost;
	private final String label;

	TerrainType(double cost, String label) {
		this.cost = cost;
		this.label = label;
	}

	public double getCost() {
		return cost;
	}

	public String getLabel() {
		return label;
	}

	// Default cost for unclassified terrain
	public static double getDefaultCost() {
		return UNKNOWN.getCost();
	}

	// Water blocks are completely impassable
	public boolean isImpassable() {
		return this == WATER;
	}

	// Difficult terrain that significantly slows movement
	public boolean isDifficult() {
		return this == WATER || this == BUILDING || this == TALL_VEGETATION || this == ROCKY;
	}

	@Override
	public String toString() {
		return label;
	}
}