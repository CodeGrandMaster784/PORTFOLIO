package algorithms;

import DSA.ArrayList;
import DSA.Node;

public class PathResult {

	// list of nodes from start -> end
	public final ArrayList<Node> path;
	// sum of all edge weights along the path
	public final double totalCost;
	// all nodes visited during the search
	public final ArrayList<Node> explored;
	public final long timeTakenMs;
	public final String algorithmUsed;

	/**
	 * 
	 * @param path
	 * @param totalCost
	 * @param explored2
	 * @param timeTakenMs
	 * @param algorithmUsed
	 */
	public PathResult(ArrayList<Node> path, double totalCost, ArrayList<Node> explored2, long timeTakenMs,
			String algorithmUsed) {

		this.path = path;
		this.totalCost = totalCost;
		this.explored = explored2;
		this.timeTakenMs = timeTakenMs;
		this.algorithmUsed = algorithmUsed;
	}

	// number of steps in the final path
	public int pathLength() {
		return path != null ? path.size() : 0;
	}

	// Was a valid path actually found?
	public boolean pathFound() {
		return path != null && !path.isEmpty();
	}

	@Override
	public String toString() {
		return String.format("[%s] Path length: %d steps | Total cost: %.2f | Nodes explored: %d | Time: %dms",
				algorithmUsed, pathLength(), totalCost, explored.size(), timeTakenMs);
	}
}
