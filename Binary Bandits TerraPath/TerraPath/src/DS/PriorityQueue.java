package DSA;

import java.util.Comparator;

/**
 * Min-heap priority queue implementation. Elements are ordered by the
 * comparator provided at construction. Used by Dijkstra and A* for efficient
 * minimum-distance extraction.
 */
public class PriorityQueue<T> {
	// Underlying heap stored in custom ArrayList
	private ArrayList<T> heap;
	// Comparator defining element ordering
	private Comparator<T> comparator;

	public PriorityQueue(Comparator<T> comparator) {
		this.heap = new ArrayList<>();
		this.comparator = comparator;
	}

	// Insert element and restore heap property
	public void add(T element) {
		heap.add(element);
		bubbleUp(heap.size() - 1);
	}

	// Remove and return the minimum element
	public T poll() {
		if (heap.isEmpty())
			return null;
		T result = heap.get(0);
		T last = heap.remove(heap.size() - 1);
		if (!heap.isEmpty()) {
			heap.set(0, last);
			bubbleDown(0);
		}
		return result;
	}

	// Return minimum without removing
	public T peek() {
		if (heap.isEmpty())
			return null;
		return heap.get(0);
	}

	public boolean isEmpty() {
		return heap.isEmpty();
	}

	public int size() {
		return heap.size();
	}

	// Restore heap by moving element up
	private void bubbleUp(int index) {
		while (index > 0) {
			int parent = (index - 1) / 2;
			if (comparator.compare(heap.get(index), heap.get(parent)) < 0) {
				swap(index, parent);
				index = parent;
			} else {
				break;
			}
		}
	}

	// Restore heap by moving element down
	private void bubbleDown(int index) {
		int size = heap.size();
		while (true) {
			int smallest = index;
			int left = 2 * index + 1;
			int right = 2 * index + 2;

			if (left < size && comparator.compare(heap.get(left), heap.get(smallest)) < 0) {
				smallest = left;
			}
			if (right < size && comparator.compare(heap.get(right), heap.get(smallest)) < 0) {
				smallest = right;
			}
			if (smallest == index)
				break;

			swap(index, smallest);
			index = smallest;
		}
	}

	// Swap two elements in the heap
	private void swap(int i, int j) {
		T temp = heap.get(i);
		heap.set(i, heap.get(j));
		heap.set(j, temp);
	}
}