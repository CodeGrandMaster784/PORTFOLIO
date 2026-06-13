package Classification;

import model.TerrainType;

/**
 * Classifies terrain types from RGB pixel values using a k-Nearest Neighbour
 * k-NN algorithm over a labeled dataset of South African aerial imagery
 * samples.
 */
public class TerrainClassifier {

	private static final int K = 7;

	/**
	 * Classify a single RGB pixel into a terrain type. Uses hard rules first, then
	 * k-NN for ambiguous colors.
	 *
	 * @param rgb packed int (bits 23-16 = red, 15-8 = green, 7-0 = blue)
	 * @return the classified TerrainType
	 */
	public TerrainType classify(int rgb) {
		// Extract red, green, blue components
		int r = (rgb >> 16) & 0xFF;
		int g = (rgb >> 8) & 0xFF;
		int b = rgb & 0xFF;

		// blue dominant = water
		if (b > r && b > g && b > 80)
			return TerrainType.WATER;

		// green dominant = vegetation
		if (g > r && g > b && g > 60) {
			double brightness = (r + g + b) / 3.0;
			if (brightness < 80)
				return TerrainType.TALL_VEGETATION; // dark = forest
			return TerrainType.LOW_VEGETATION; // bright = grass
		}

		// low variation = gray (building, road, or rocky)
		int max = Math.max(r, Math.max(g, b));
		int min = Math.min(r, Math.min(g, b));
		if ((max - min) < 30) {
			double brightness = (r + g + b) / 3.0;
			if (brightness > 180)
				return TerrainType.BUILDING; // light gray
			if (brightness < 80)
				return TerrainType.ROAD; // dark gray
			return TerrainType.ROCKY; // medium gray
		}

		// k-NN fallback for colors that don't match hard rules
		int n = TerrainDataset.size();

		// Compute Euclidean distance from this pixel to every labeled sample
		double[] distances = new double[n];
		for (int i = 0; i < n; i++) {
			int dr = r - TerrainDataset.SAMPLES[i][0];
			int dg = g - TerrainDataset.SAMPLES[i][1];
			int db = b - TerrainDataset.SAMPLES[i][2];
			distances[i] = Math.sqrt(dr * dr + dg * dg + db * db);
		}

		// Find the K nearest neighbors and let them vote on the terrain type
		int[] votes = new int[TerrainType.values().length];
		for (int neighbor = 0; neighbor < K; neighbor++) {
			int nearest = 0;
			for (int i = 1; i < n; i++) {
				if (distances[i] < distances[nearest]) {
					nearest = i;
				}
			}
			votes[TerrainDataset.LABELS[nearest]]++;
			distances[nearest] = Double.MAX_VALUE; // mark sample as used
		}

		// Return the terrain type with the most votes
		int best = 0;
		for (int i = 1; i < votes.length; i++) {
			if (votes[i] > votes[best]) {
				best = i;
			}
		}
		return TerrainType.values()[best];
	}
}