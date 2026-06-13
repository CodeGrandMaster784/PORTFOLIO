package DSA;
import java.util.Objects;

/**
 * Represents a weighted connection between two nodes in the graph.
 * For undirected graphs, edges are considered equal regardless of direction.
 */
public class Edge implements Comparable<Edge> {

    // The destination node this edge points to
    private final Node target;
    // Cost to traverse this edge
    private double weight;
    // The origin node (null for undirected neighbor lists)
    private final Node source;

    // Visualization flags for UI rendering
    private boolean isPathEdge;
    private boolean isExploredEdge;

    /**
     * Full constructor with source, target, and weight.
     */
    public Edge(Node target, double weight, Node source) {
        super();
        this.target = target;
        this.weight = weight;
        this.source = source;
        this.isPathEdge = false;
        this.isExploredEdge = false;
    }

    /**
     * Shorthand constructor for undirected edges (source = null).
     */
    public Edge(Node target, double weight) {
        this(target, weight, null);
    }

    //Getters 

    public Node getTarget() { return target; }
    public Node getSource() { return source; }
    public double getWeight() { return weight; }
    public boolean isPathEdge() { return isPathEdge; }
    public boolean isExploredEdge() { return isExploredEdge; }

    //Setters

    public void setWeight(double weight) { this.weight = weight; }
    public void setPathEdge(boolean isPath) { this.isPathEdge = isPath; }
    public void setExploredEdge(boolean isExplored) { this.isExploredEdge = isExplored; }

    // Compare edges by weight (for priority queues)
    @Override
    public int compareTo(Edge o) {
        return Double.compare(this.weight, o.weight);
    }

    // Order-independent hash for undirected edges
    @Override
    public int hashCode() {
        if (source != null) {
            return Objects.hash(source, target) + Objects.hash(target, source);
        }
        return Objects.hash(target);
    }

    // Two undirected edges are equal if they connect the same nodes
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (!(obj instanceof Edge)) return false;

        Edge other = (Edge) obj;
        if (this.source != null && other.source != null) {
            return (this.source.equals(other.source) && this.target.equals(other.target))
                || (this.source.equals(other.target) && this.target.equals(other.source));
        }
        return this.target.equals(other.target);
    }

    @Override
    public String toString() {
        if (source != null) {
            return String.format("Edge[%s → %s, weight:%.2f]",
                source.getCoordinateKey(), target.getCoordinateKey(), weight);
        }
        return String.format("Edge[→ %s, weight:%.2f]", target.getCoordinateKey(), weight);
    }

    //Distance helpers

    public double getEuclideanDistance() {
        if (source == null) return 0.0;
        return source.euclideanDistanceTo(target);
    }

    public double getManhattanDistance() {
        if (source == null) return 0.0;
        return source.manhattanDistanceTo(target);
    }

    //Weight modifiers

    public void applyTerrainPenalty(double penalty) {
        this.weight *= penalty;
    }

    public void normalizeWeight(double maxWeight) {
        this.weight = this.weight / maxWeight;
    }
}