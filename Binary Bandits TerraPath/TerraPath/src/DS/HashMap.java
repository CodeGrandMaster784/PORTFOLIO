package DSA;

/**
 * Custom HashMap. Keys are hashed into 16 buckets; collisions are stored as
 * linked lists. Provides O(1) average-cases.
 */
public class HashMap<K, V> {

	// Array of linked list heads ("buckets")
	private ArrayList<Entry> buckets;
	// Number of key-value pairs stored
	private int count;
	private static final int DEFAULT_CAPACITY = 16;

	// Initialize buckets with null entries
	public HashMap() {
		this.buckets = new ArrayList<>(DEFAULT_CAPACITY);
		for (int i = 0; i < DEFAULT_CAPACITY; i++) {
			buckets.add(null);
		}
		this.count = 0;
	}

	// Hash the key to a bucket index
	private int getBucketIndex(K key) {
		int hash = key.hashCode();
		return Math.abs(hash) % buckets.size();
	}

	// Insert or update a key-value pair
	public void put(K key, V value) {
		int index = getBucketIndex(key);
		Entry<K, V> head = buckets.get(index);

		// Check if key already exists in chain
		Entry<K, V> current = head;
		while (current != null) {
			if (current.getKey().equals(key)) {
				current.setValue(value);
				return;
			}
			current = current.getNext();
		}

		// Key not found — add new entry at front of chain
		Entry<K, V> newEntry = new Entry<>(key, value);
		newEntry.setNext(head);
		buckets.set(index, newEntry);
		count++;
	}

	// Retrieve value by key (returns null if not found)
	public V get(K key) {
		int index = getBucketIndex(key);
		Entry<K, V> current = buckets.get(index);

		while (current != null) {
			if (current.getKey().equals(key)) {
				return current.getValue();
			}
			current = current.getNext();
		}
		return null;
	}

	// Remove a key-value pair and return its value
	public V remove(K key) {
		int index = getBucketIndex(key);
		Entry<K, V> current = buckets.get(index);
		Entry<K, V> prev = null;

		while (current != null) {
			if (current.getKey().equals(key)) {
				if (prev == null) {
					// Removing head of chain
					buckets.set(index, current.getNext());
				} else {
					// Removing middle or tail
					prev.setNext(current.getNext());
				}
				count--;
				return current.getValue();
			}
			prev = current;
			current = current.getNext();
		}
		return null;
	}

	// Check if key exists
	public boolean containsKey(K key) {
		return get(key) != null;
	}

	public int size() {
		return this.count;
	}

	public boolean isEmpty() {
		return count == 0;
	}

	// Reset all buckets
	public void clear() {
		for (int i = 0; i < buckets.size(); i++) {
			buckets.set(i, null);
		}
		count = 0;
	}

	// Get value or return default if key not found
	public V getOrDefault(K key, V defaultValue) {
		V value = get(key);
		return value != null ? value : defaultValue;
	}
}