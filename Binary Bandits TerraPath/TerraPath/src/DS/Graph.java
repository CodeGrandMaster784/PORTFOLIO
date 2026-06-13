package DSA;

/**
 * Undirected weighted graph using adjacency list representation. Supports full
 * CRUD operations for nodes and edges, with O(1) node lookup via custom
 * HashMap.
 */
public class Graph {

	// Node storage
	private ArrayList<Node> nodes;
	private HashMap<String, Node> nodeMap;

	// Graph metadata
	private int numNodes;
	private int edgeCount;
	private boolean isDirected;

	// Bounds
	private int minX, maxX, minY, maxY;

	// Default constructor
	public Graph() {
		this.nodes = new ArrayList<>();
		this.nodeMap = new HashMap<>();
		this.numNodes = 0;
		this.edgeCount = 0;
		this.isDirected = false;
		this.minX = Integer.MAX_VALUE;
		this.maxX = Integer.MIN_VALUE;
		this.minY = Integer.MAX_VALUE;
		this.maxY = Integer.MIN_VALUE;
	}

	// Constructor with directed/undirected flag
	public Graph(boolean isDirected) {
		this();
		this.isDirected = isDirected;
	}

	// Recalculate bounding box by scanning all nodes
	private void recalculateBounds() {
		if (nodes.size() == 0) {
			this.minX = Integer.MAX_VALUE;
			this.maxX = Integer.MIN_VALUE;
			this.minY = Integer.MAX_VALUE;
			this.maxY = Integer.MIN_VALUE;
			return;
		}

		Node firstNode = nodes.get(0);
		this.minX = firstNode.getX();
		this.maxX = firstNode.getX();
		this.minY = firstNode.getY();
		this.maxY = firstNode.getY();

		for (int i = 1; i < nodes.size(); i++) {
			Node current = nodes.get(i);
			if (current.getX() < this.minX)
				this.minX = current.getX();
			if (current.getX() > this.maxX)
				this.maxX = current.getX();
			if (current.getY() < this.minY)
				this.minY = current.getY();
			if (current.getY() > this.maxY)
				this.maxY = current.getY();
		}
	}

	// Node CRUD
	/**
	 * Add a node. Rejects duplicates at the same coordinates.
	 */
	public boolean addNode(Node node) {
		for (int i = 0; i < nodes.size(); i++) {
			if ((nodes.get(i).getX() == node.getX()) && (nodes.get(i).getY() == node.getY())) {
				return false;
			}
		}

		nodes.add(node);
		nodeMap.put(node.getCoordinateKey(), node);
		numNodes++;

		// Update bounds efficiently
		if (numNodes == 1) {
			this.minX = node.getX();
			this.maxX = node.getX();
			this.minY = node.getY();
			this.maxY = node.getY();
		} else {
			if (node.getX() < this.minX)
				this.minX = node.getX();
			if (node.getX() > this.maxX)
				this.maxX = node.getX();
			if (node.getY() < this.minY)
				this.minY = node.getY();
			if (node.getY() > this.maxY)
				this.maxY = node.getY();
		}
		return true;
	}

	/**
	 * Remove a node and all edges connected to it.
	 */
	public boolean removeNode(int x, int y) {
		Node targetNode = null;
		int targetIndex = -1;

		for (int i = 0; i < nodes.size(); i++) {
			if (nodes.get(i).getX() == x && nodes.get(i).getY() == y) {
				targetNode = nodes.get(i);
				targetIndex = i;
				break;
			}
		}
		if (targetNode == null)
			return false;

		// Remove outgoing edges
		ArrayList<Edge> nodeNeighbours = targetNode.getNeighbors();
		int counter = nodeNeighbours.size();
		edgeCount -= counter;
		nodeNeighbours.clear();

		// Remove incoming edges from other nodes
		for (int i = 0; i < nodes.size(); i++) {
			if (i == targetIndex)
				continue;
			for (int k = 0; k < nodes.get(i).getNeighbors().size(); k++) {
				if (nodes.get(i).getNeighbors().get(k).getTarget().equals(targetNode)) {
					nodes.get(i).getNeighbors().remove(k);
					edgeCount--;
					k--;
				}
			}
		}

		nodes.remove(targetIndex);
		nodeMap.remove(targetNode.getCoordinateKey());
		numNodes--;

		// Recalculate bounds if removed node was at edge
		if (targetNode.getX() == this.minX || targetNode.getX() == this.maxX || targetNode.getY() == this.minY
				|| targetNode.getY() == this.maxY) {
			recalculateBounds();
		}
		return true;
	}

	// Convenience overload
	public boolean removeNode(Node node) {
		return removeNode(node.getX(), node.getY());
	}

	// node lookup by coordinates
	public Node getNode(int x, int y) {
		return nodeMap.get(x + "," + y);
	}

	// Lookup by coordinate key string
	public Node getNode(String key) {
		return nodeMap.get(key);
	}

	// Edge CRUD
	/**
	 * Add an undirected edge (or directed if isDirected=true).
	 */
	public void addEdge(Node source, Node target, double weight) {
		Edge edge = new Edge(target, weight, source);
		source.addNeighbour(edge);
		edgeCount++;

		if (!isDirected) {
			Edge reverseEdge = new Edge(source, weight, target);
			target.addNeighbour(reverseEdge);
			edgeCount++;
		}
	}

	// Add edge by coordinate pairs
	public void addEdge(int x1, int y1, int x2, int y2, double weight) throws Exception {
		Node source = getNode(x1, y1);
		Node target = getNode(x2, y2);
		if (source != null && target != null) {
			addEdge(source, target, weight);
		} else {
			throw new Exception("No nodes");
		}
	}

	// Remove edge and its reverse (if undirected)
	public boolean removeEdge(Node source, Node target) {
		for (int i = 0; i < source.getNeighbors().size(); i++) {
			if (source.getNeighbors().get(i).getTarget().equals(target)) {
				source.getNeighbors().remove(i);
				edgeCount--;

				if (!isDirected) {
					for (int k = 0; k < target.getNeighbors().size(); k++) {
						if (target.getNeighbors().get(k).getTarget().equals(source)) {
							target.getNeighbors().remove(k);
							edgeCount--;
							break;
						}
					}
				}
				return true;
			}
		}
		return false;
	}

	// Check if edge exists
	public boolean hasEdge(Node source, Node target) {
		for (int i = 0; i < source.getNeighbors().size(); i++) {
			if (source.getNeighbors().get(i).getTarget().equals(target))
				return true;
		}
		return false;
	}

	// Get edge weight (returns infinity if no edge)
	public double getEdgeWeight(Node source, Node target) {
		for (int i = 0; i < source.getNeighbors().size(); i++) {
			if (source.getNeighbors().get(i).getTarget().equals(target)) {
				return source.getNeighbors().get(i).getWeight();
			}
		}
		return Double.POSITIVE_INFINITY;
	}

	// Utility

	public ArrayList<Node> getNodes() {
		return nodes;
	}

	public int getNodeCount() {
		return numNodes;
	}

	public int getEdgeCount() {
		return edgeCount;
	}

	public boolean isEmpty() {
		return numNodes == 0;
	}

	public void clear() {
		nodeMap.clear();
		nodes.clear();
		numNodes = 0;
		edgeCount = 0;
		resetBounds();
	}

	public ArrayList<Edge> getNeighbors(Node node) {
		return node.getNeighbors();
	}

	public ArrayList<Edge> getNeighbors(int x, int y) {
		Node node = getNode(x, y);
		if (node != null)
			return node.getNeighbors();
		return new ArrayList<Edge>();
	}

	private void resetBounds() {
		minX = Integer.MAX_VALUE;
		maxX = Integer.MIN_VALUE;
		minY = Integer.MAX_VALUE;
		maxY = Integer.MIN_VALUE;
	}

	public boolean containsNode(int x, int y) {
		return nodeMap.containsKey(x + "," + y);
	}

	public int getWidth() {
		return maxX - minX + 1;
	}

	public int getHeight() {
		return maxY - minY + 1;
	}

	// Convert to 2D grid for algorithms that need array access
	public Node[][] toGrid() {
		Node[][] newArray = new Node[getWidth()][getHeight()];
		for (int i = 0; i < nodes.size(); i++) {
			newArray[nodes.get(i).getX() - this.minX][nodes.get(i).getY() - this.minY] = nodes.get(i);
		}
		return newArray;
	}

	// Find all nodes within a rectangular region
	public ArrayList<Node> getNodesInRegion(int minX, int minY, int maxX, int maxY) {
		ArrayList<Node> newArrayList = new ArrayList<Node>();
		for (int i = 0; i < nodes.size(); i++) {
			if ((nodes.get(i).getX() <= maxX && nodes.get(i).getX() >= minX)
					&& (nodes.get(i).getY() <= maxY && nodes.get(i).getY() >= minY)) {
				newArrayList.add(nodes.get(i));
			}
		}
		return newArrayList;
	}

	@Override
	public String toString() {
		return "Graph[nodes: " + numNodes + ", edges: " + edgeCount + ", directed: " + isDirected + "]";
	}

	// Debug: print every node and its connections
	public void printAdjacencyList() {
		for (int i = 0; i < nodes.size(); i++) {
			Node current = nodes.get(i);
			System.out.print("Node(" + current.getX() + "," + current.getY() + ")");
			ArrayList<Edge> neighbors = current.getNeighbors();
			for (int j = 0; j < neighbors.size(); j++) {
				Edge e = neighbors.get(j);
				System.out.print(
						" -> (" + e.getTarget().getX() + "," + e.getTarget().getY() + ") weight: " + e.getWeight());
			}
			System.out.println();
		}
	}
}