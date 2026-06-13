package algorithms;

import java.util.Comparator;

import DSA.ArrayList;
import DSA.Edge;
import DSA.Graph;
import DSA.HashMap;
import DSA.Node;
import DSA.PriorityQueue;

/**
 * A* pathfinding algorithm. Finds the shortest path using a heuristic to guide
 * the search.
 */
public class AStar {

	/**
	 * Estimates distance between two nodes using straight-line distance.
	 *
	 * @param a Current node
	 * @param b Goal node
	 * @return Euclidean distance
	 */
	private double heuristic(Node a, Node b) {
		// Euclidean distance
		int dx = a.x - b.x;
		int dy = a.y - b.y;
		return Math.sqrt(dx * dx + dy * dy);
	}

	/**
	 * Builds the path by backtracking from end to start.
	 *
	 * @param prev Map of each node to its parent
	 * @param end  The goal node
	 * @return Path from start to end
	 */
	private ArrayList<Node> reconstructPath(HashMap<Node, Node> prev, Node end) {
		ArrayList<Node> path = new ArrayList<>();
		// working backwards, inserting nodes at the front
		for (Node n = end; n != null; n = prev.get(n))
			path.add(0, n);
		return path;
	}

	/**
	 * Runs the A* algorithm on the given graph.
	 *
	 * @param g     The graph to search
	 * @param start Starting node
	 * @param end   Destination node
	 * @return PathResult with the found path, cost, and stats
	 */
	public PathResult findPath(Graph g, Node start, Node end) {
		long startTime = System.currentTimeMillis();
		HashMap<Node, Double> gScore = new HashMap<>();
		HashMap<Node, Node> prev = new HashMap<>();
		ArrayList<Node> explored = new ArrayList<>();

		gScore.put(start, 0.0);
		PriorityQueue<Node> open = new PriorityQueue<>(
				Comparator.comparingDouble(n -> gScore.getOrDefault(n, Double.MAX_VALUE) + heuristic(n, end)));
		open.add(start);

		while (!open.isEmpty()) {
			Node u = open.poll();
			explored.add(u);
			if (u == end)
				break;

			for (Edge e : u.neighbours) {
				double tentative = gScore.getOrDefault(u, Double.MAX_VALUE) + e.getWeight();
				if (tentative < gScore.getOrDefault(e.getTarget(), Double.MAX_VALUE)) {
					gScore.put(e.getTarget(), tentative);
					prev.put(e.getTarget(), u);
					open.add(e.getTarget());
				}
			}
		}

		return new PathResult(reconstructPath(prev, end), gScore.getOrDefault(end, -1.0), explored,
				System.currentTimeMillis() - startTime, "A*");
	}
}
