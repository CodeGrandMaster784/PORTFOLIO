package DSA;

import java.util.Iterator;

/**
 * Generic dynamic array implementation. Supports add, remove, get, set, and
 * iteration.
 */
public class ArrayList<T> implements Iterable<T> {

	// Class variables
	private T[] elements;
	private int size;
	private static final int DEFAULT_CAPACITY = 10;

	// Default constructor
	public ArrayList() {
		elements = (T[]) new Object[DEFAULT_CAPACITY];
		size = 0;
	}

	// Constructor with initial capacity
	public ArrayList(int initialCapacity) {
		elements = (T[]) new Object[initialCapacity];
		size = 0;
	}

	// Add element to end of list
	public void add(T element) {
		if (size == elements.length) {
			resize();
		}
		elements[size] = element;
		size++;
	}

	// Get element at index
	@SuppressWarnings("unchecked")
	public T get(int index) {
		if (index < 0 || index >= size) {
			throw new IndexOutOfBoundsException("Index: " + index + ", Size: " + size);
		}
		return (T) elements[index];
	}

	// Remove element at index, shift remaining left
	@SuppressWarnings("unchecked")
	public T remove(int index) {
		if (index < 0 || index >= size) {
			throw new IndexOutOfBoundsException("Index: " + index + ", Size: " + size);
		}
		T removed = (T) elements[index];
		for (int i = index; i < size - 1; i++) {
			elements[i] = elements[i + 1];
		}
		elements[size - 1] = null;
		size--;
		return removed;
	}

	// Remove first instannce of the element by value
	public boolean remove(T element) {
		for (int i = 0; i < size; i++) {
			if (elements[i].equals(element)) {
				remove(i);
				return true;
			}
		}
		return false;
	}

	// Return number of elements
	public int size() {
		return size;
	}

	// Check if list is empty
	public boolean isEmpty() {
		return size == 0;
	}

	// Clear all elements
	public void clear() {
		elements = (T[]) new Object[DEFAULT_CAPACITY];
		size = 0;
	}

	// Check if element exists in list
	public boolean contains(T element) {
		for (int i = 0; i < size; i++) {
			if (elements[i].equals(element)) {
				return true;
			}
		}
		return false;
	}

	// Find index of first occurrence
	public int indexOf(T element) {
		for (int i = 0; i < size; i++) {
			if (elements[i].equals(element)) {
				return i;
			}
		}
		return -1;
	}

	// Double the array capacity when full
	private void resize() {
		T[] newElements = (T[]) new Object[elements.length * 2];
		for (int i = 0; i < size; i++) {
			newElements[i] = elements[i];
		}
		elements = newElements;
	}

	@Override
	public String toString() {
		StringBuilder sb = new StringBuilder("[");
		for (int i = 0; i < size; i++) {
			sb.append(elements[i]);
			if (i < size - 1) {
				sb.append(", ");
			}
		}
		sb.append("]");
		return sb.toString();
	}

	@Override
	public Iterator<T> iterator() {
		// TODO Auto-generated method stub
		return new ArrayListIterator<>(this);
	}

	// Insert element at specific index, shift right
	public void add(int index, T element) {
		// TODO Auto-generated method stub
		if (index < 0 || index > size) {
			throw new IndexOutOfBoundsException("Index: " + index + ", Size: " + size);
		}
		if (size == elements.length) {
			resize();
		}
		// Shift elements right
		for (int i = size; i > index; i--) {
			elements[i] = elements[i - 1];
		}
		elements[index] = element;
		size++;

	}

	// Replace element at index, return old value
	public T set(int index, T element) {
		if (index < 0 || index >= size) {
			throw new IndexOutOfBoundsException("Index: " + index + ", Size: " + size);
		}
		T old = elements[index];
		elements[index] = element;
		return old;
	}

}
