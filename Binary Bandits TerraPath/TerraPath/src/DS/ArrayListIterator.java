package DSA;
import java.util.Iterator;

public class ArrayListIterator<T> implements Iterator<T> {
	private ArrayList<T> list;
	private int cursor;

	/**
	 * The constructor
	 * 
	 * @param list the list to iterate over
	 */
	public ArrayListIterator(ArrayList<T> list) {
		this.list = list;
		this.cursor = 0;
	}

	@Override
	public boolean hasNext() {
		// TODO Auto-generated method stub
		return cursor < list.size();
	}

	@Override
	public T next() {
		// TODO Auto-generated method stub
		if (!hasNext()) {
			throw new RuntimeException("No more elements in the list");
		}

		T item = list.get(cursor);
		cursor++;
		return item;
	}

	@Override
	public void remove() {
		// TODO Auto-generated method stub
		// do nothing - keep java happy
	}

}
