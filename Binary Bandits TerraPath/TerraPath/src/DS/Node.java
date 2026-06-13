package DSA;

import java.util.Objects;

import model.TerrainType;

/**
 * Represents a single grid block in the terrain graph. Each node stores its
 * position, terrain type, traversal cost, and neighbour edges.
 */
public class Node implements Comparable<Node> {

	// Grid position
	public final int x;
	public final int y;

	// Traversal cost(derived from terrain type)
	public double baseCost;

	// Classified terrain type for this cell
	private TerrainType terrainType;

	// Adjacent edges (using custom ArrayList)
	public ArrayList<Edge> neighbours;

	// UI visualization flags
	private boolean isStartNode;
	private boolean isEndNode;
	private boolean isPathNode;

	// Constructors
	// Default: unknown terrain with default cost
	public Node(int x, int y) {
		super();
		this.x = x;
		this.y = y;
		this.neighbours = new ArrayList<>();
		this.terrainType = TerrainType.UNKNOWN;
		this.baseCost = TerrainType.UNKNOWN.getCost();
	}

	// Custom traversal cost
	public Node(int x, int y, double baseCost) {
		super();
		this.x = x;
		this.y = y;
		this.baseCost = baseCost;
		this.neighbours = new ArrayList<>();
		this.terrainType = TerrainType.UNKNOWN;
	}

	// Terrain type(cost auto-derived)
	public Node(int x, int y, TerrainType terrainType) {
		super();
		this.x = x;
		this.y = y;
		this.terrainType = terrainType;
		this.neighbours = new ArrayList<>();
		this.baseCost = terrainType.getCost();
	}

	// Getters
	public int getX() {
		return x;
	}

	public int getY() {
		return y;
	}

	public double getBaseCost() {
		return baseCost;
	}

	public TerrainType getTerrainType() {
		return terrainType;
	}

	public ArrayList<Edge> getNeighbors() {
		return neighbours;
	}

	public boolean isStartNode() {
		return isStartNode;
	}

	public boolean isEndNode() {
		return isEndNode;
	}

	public boolean isPathNode() {
		return isPathNode;
	}

	// Setters
	public void setBaseCost(double cost) {
		this.baseCost = cost;
	}

	public void setTerrainType(TerrainType type) {
		this.terrainType = type;
		this.baseCost = type.getCost(); // Keep cost in sync with terrain
	}

	public void setStartNode(boolean isStart) {
		this.isStartNode = isStart;
	}

	public void setEndNode(boolean isEnd) {
		this.isEndNode = isEnd;
	}

	public void setPathNode(boolean isPath) {
		this.isPathNode = isPath;
	}

	// Neighbour management
	// Add an edge to this node's adjacency list
	public void addNeighbour(Edge edge) {
		neighbours.add(edge);
	}

	// Remove all edges pointing to the given target node
	public void removeNeighbour(Node targetNode) {
		for (int i = 0; i < neighbours.size(); i++) {
			if (neighbours.get(i).getTarget().equals(targetNode)) {
				neighbours.remove(i);
				i--; // Adjust index after removal
			}
		}
	}

	// Compare nodes by traversal cost (for priority queues)
	@Override
	public int compareTo(Node other) {
		return Double.compare(this.baseCost, other.baseCost);
	}

	// Equality & Hashing
	// Two nodes are equal if they have the same grid coordinates
	@Override
	public boolean equals(Object obj) {
		if (this == obj)
			return true;
		if (!(obj instanceof Node))
			return false;
		Node other = (Node) obj;
		return this.x == other.x && this.y == other.y;
	}

	@Override
	public int hashCode() {
		return Objects.hash(x, y);
	}

	@Override
	public String toString() {
		return String.format("Node(%d,%d)[cost:%.1f,type:%s]", x, y, baseCost, terrainType);
	}

	// Utility
	// Coordinate key for HashMap lookup
	public String getCoordinateKey() {
		return x + "," + y;
	}

	// Straight-line distance to another node
	public double euclideanDistanceTo(Node other) {
		int dx = this.x - other.x;
		int dy = this.y - other.y;
		return Math.sqrt(dx * dx + dy * dy);
	}

	// Grid-based distance (no diagonals)
	public double manhattanDistanceTo(Node other) {
		return Math.abs(this.x - other.x) + Math.abs(this.y - other.y);
	}
}