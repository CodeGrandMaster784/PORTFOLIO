package algorithms;

import java.util.Comparator;
import DSA.ArrayList;
import DSA.Edge;
import DSA.Graph;
import DSA.Node;
import DSA.PriorityQueue;
import DSA.HashMap;

/**
 * Dijkstra's shortest path algorithm. Finds the optimal path by exploring nodes
 * in order of distance from start.
 */
public class Dijkstra {

	/**
	 * Runs Dijkstra's algorithm on the given graph.
	 *
	 * @param g     The graph to search
	 * @param start Starting node
	 * @param end   Destination node
	 * @return PathResult with the found path, cost, and stats
	 */
	public PathResult findPath(Graph g, Node start, Node end) {

		// Stores the distances of the shortest path
		HashMap<Node, Double> dist = new HashMap<>();

		// Stores previous node for the path construction later
		HashMap<Node, Node> prev = new HashMap<>();

		// Priority Queue ordered by the currently shortest distance
		PriorityQueue<Node> pq = new PriorityQueue<>(
				Comparator.comparingDouble(n -> dist.getOrDefault(n, Double.MAX_VALUE)));

		// Keep track off the nodes we explore during the search
		ArrayList<Node> explored = new ArrayList<Node>();

		// record start time
		long startTime = System.currentTimeMillis();

		// Initialize start node with no distance
		dist.put(start, 0.0);
		pq.add(start);

		// Main Dijkstra loop
		while (!pq.isEmpty()) {
			Node u = pq.poll();
			explored.add(u);
			if (u == end)
				break;

			// Go through all its neighbours
			for (Edge e : u.neighbours) {
				double newDist = dist.getOrDefault(u, Double.MAX_VALUE) + e.getWeight();
				if (newDist < dist.getOrDefault(e.getTarget(), Double.MAX_VALUE)) {
					dist.put(e.getTarget(), newDist);
					prev.put(e.getTarget(), u);
					pq.add(e.getTarget());
				}
			}
		}

		// Calculate execution time
		long elapsed = System.currentTimeMillis() - startTime; // add startTime = System.currentTimeMillis() at the top
		return new PathResult(reconstructPath(prev, end), dist.getOrDefault(end, -1.0), explored, elapsed, "Dijkstra");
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
		for (Node n = end; n != null; n = prev.get(n))
			path.add(0, n);
		return path;
	}
}
