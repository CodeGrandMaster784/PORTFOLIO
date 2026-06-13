package Classification;

import model.TerrainType;

/**
 * Cleaned dataset — 216 labeled samples across 8 terrain types. Mapped to
 * expanded TerrainType enum for realistic SA terrain classification.
 */
public class TerrainDataset {

	public static final int[] LABELS;
	public static final int[][] SAMPLES;

	static {
		Object[][] raw = {

				// Water samples(66 samples)
				{ 72, 106, 115, TerrainType.WATER }, { 61, 78, 69, TerrainType.WATER }, { 9, 8, 12, TerrainType.WATER },
				{ 42, 57, 62, TerrainType.WATER }, { 22, 50, 61, TerrainType.WATER }, { 57, 92, 78, TerrainType.WATER },
				{ 100, 121, 117, TerrainType.WATER }, { 27, 36, 35, TerrainType.WATER },
				{ 6, 36, 47, TerrainType.WATER }, { 124, 141, 109, TerrainType.WATER },
				{ 35, 53, 56, TerrainType.WATER }, { 37, 66, 70, TerrainType.WATER }, { 14, 25, 20, TerrainType.WATER },
				{ 0, 9, 19, TerrainType.WATER }, { 99, 114, 107, TerrainType.WATER }, { 34, 76, 74, TerrainType.WATER },
				{ 30, 35, 31, TerrainType.WATER }, { 83, 115, 104, TerrainType.WATER },
				{ 20, 41, 34, TerrainType.WATER }, { 69, 102, 80, TerrainType.WATER },
				{ 85, 103, 106, TerrainType.WATER }, { 23, 65, 55, TerrainType.WATER },
				{ 61, 89, 78, TerrainType.WATER }, { 73, 98, 78, TerrainType.WATER },
				{ 88, 128, 108, TerrainType.WATER }, { 48, 75, 76, TerrainType.WATER },
				{ 37, 64, 56, TerrainType.WATER }, { 33, 70, 70, TerrainType.WATER }, { 21, 50, 51, TerrainType.WATER },
				{ 46, 78, 74, TerrainType.WATER }, { 49, 68, 64, TerrainType.WATER },
				{ 59, 107, 124, TerrainType.WATER }, { 30, 46, 33, TerrainType.WATER },
				{ 34, 56, 58, TerrainType.WATER }, { 66, 88, 85, TerrainType.WATER }, { 47, 85, 74, TerrainType.WATER },
				{ 24, 36, 42, TerrainType.WATER }, { 113, 106, 89, TerrainType.WATER },
				{ 68, 106, 121, TerrainType.WATER }, { 101, 124, 95, TerrainType.WATER },
				{ 77, 106, 93, TerrainType.WATER }, { 81, 111, 101, TerrainType.WATER },
				{ 38, 24, 39, TerrainType.WATER }, { 36, 14, 28, TerrainType.WATER }, { 22, 20, 26, TerrainType.WATER },
				{ 1, 33, 31, TerrainType.WATER }, { 22, 21, 27, TerrainType.WATER }, { 38, 94, 109, TerrainType.WATER },
				{ 17, 50, 83, TerrainType.WATER }, { 6, 9, 37, TerrainType.WATER }, { 20, 48, 59, TerrainType.WATER },
				{ 48, 79, 55, TerrainType.WATER }, { 56, 152, 184, TerrainType.WATER },
				{ 38, 41, 58, TerrainType.WATER }, { 22, 28, 24, TerrainType.WATER }, { 25, 92, 99, TerrainType.WATER },
				{ 38, 64, 77, TerrainType.WATER }, { 12, 61, 66, TerrainType.WATER },
				{ 12, 66, 112, TerrainType.WATER }, { 7, 37, 75, TerrainType.WATER },
				{ 124, 178, 162, TerrainType.WATER }, { 22, 66, 61, TerrainType.WATER },
				{ 4, 40, 93, TerrainType.WATER }, { 0, 6, 61, TerrainType.WATER }, { 18, 15, 35, TerrainType.WATER },
				{ 6, 34, 46, TerrainType.WATER }, { 31, 31, 34, TerrainType.WATER },

				// Building samples(17 samples)
				{ 152, 164, 184, TerrainType.BUILDING }, { 158, 170, 182, TerrainType.BUILDING },
				{ 169, 166, 176, TerrainType.BUILDING }, { 155, 154, 158, TerrainType.BUILDING },
				{ 152, 153, 158, TerrainType.BUILDING }, { 130, 134, 146, TerrainType.BUILDING },
				{ 178, 174, 164, TerrainType.BUILDING }, { 82, 85, 93, TerrainType.BUILDING },
				{ 46, 42, 65, TerrainType.BUILDING }, { 83, 76, 91, TerrainType.BUILDING },
				{ 104, 96, 103, TerrainType.BUILDING }, { 107, 96, 104, TerrainType.BUILDING },
				{ 200, 204, 190, TerrainType.BUILDING }, { 206, 198, 185, TerrainType.BUILDING },
				{ 135, 136, 129, TerrainType.BUILDING }, { 172, 176, 159, TerrainType.BUILDING },
				{ 107, 106, 103, TerrainType.BUILDING },

				// Road samples(10 samples)
				{ 115, 120, 133, TerrainType.ROAD }, { 149, 150, 134, TerrainType.ROAD },
				{ 62, 65, 57, TerrainType.ROAD }, { 91, 93, 80, TerrainType.ROAD }, { 69, 75, 72, TerrainType.ROAD },
				{ 40, 50, 42, TerrainType.ROAD }, { 86, 88, 67, TerrainType.ROAD }, { 88, 88, 63, TerrainType.ROAD },
				{ 65, 71, 52, TerrainType.ROAD }, { 76, 69, 50, TerrainType.ROAD },

				// Rocky(8 samples)
				{ 102, 86, 91, TerrainType.ROCKY }, { 112, 83, 69, TerrainType.ROCKY },
				{ 102, 78, 77, TerrainType.ROCKY }, { 121, 102, 95, TerrainType.ROCKY },
				{ 103, 87, 79, TerrainType.ROCKY }, { 89, 79, 62, TerrainType.ROCKY },
				{ 66, 83, 59, TerrainType.ROCKY }, { 84, 95, 79, TerrainType.ROCKY },

				// TALL_VEGETATION(23 samples)
				{ 67, 91, 67, TerrainType.TALL_VEGETATION }, { 41, 55, 38, TerrainType.TALL_VEGETATION },
				{ 34, 61, 56, TerrainType.TALL_VEGETATION }, { 38, 62, 48, TerrainType.TALL_VEGETATION },
				{ 50, 60, 51, TerrainType.TALL_VEGETATION }, { 53, 79, 78, TerrainType.TALL_VEGETATION },
				{ 43, 66, 36, TerrainType.TALL_VEGETATION }, { 70, 85, 64, TerrainType.TALL_VEGETATION },
				{ 17, 18, 13, TerrainType.TALL_VEGETATION }, { 31, 37, 24, TerrainType.TALL_VEGETATION },
				{ 44, 63, 35, TerrainType.TALL_VEGETATION }, { 51, 64, 38, TerrainType.TALL_VEGETATION },
				{ 31, 54, 27, TerrainType.TALL_VEGETATION }, { 41, 56, 34, TerrainType.TALL_VEGETATION },
				{ 66, 82, 61, TerrainType.TALL_VEGETATION }, { 61, 85, 61, TerrainType.TALL_VEGETATION },
				{ 61, 74, 44, TerrainType.TALL_VEGETATION }, { 49, 70, 36, TerrainType.TALL_VEGETATION },
				{ 82, 99, 73, TerrainType.TALL_VEGETATION }, { 41, 75, 48, TerrainType.TALL_VEGETATION },
				{ 20, 30, 21, TerrainType.TALL_VEGETATION }, { 55, 81, 56, TerrainType.TALL_VEGETATION },
				{ 65, 89, 67, TerrainType.TALL_VEGETATION },

				// SAND(10 samples)
				{ 220, 188, 141, TerrainType.SAND }, { 212, 188, 160, TerrainType.SAND },
				{ 201, 166, 136, TerrainType.SAND }, { 209, 172, 131, TerrainType.SAND },
				{ 191, 167, 131, TerrainType.SAND }, { 188, 177, 148, TerrainType.SAND },
				{ 164, 163, 143, TerrainType.SAND }, { 139, 139, 122, TerrainType.SAND },
				{ 188, 171, 145, TerrainType.SAND }, { 183, 173, 163, TerrainType.SAND },

				// LOW_VEGETATION(47 samples)
				{ 55, 79, 65, TerrainType.LOW_VEGETATION }, { 57, 82, 76, TerrainType.LOW_VEGETATION },
				{ 41, 67, 58, TerrainType.LOW_VEGETATION }, { 36, 63, 38, TerrainType.LOW_VEGETATION },
				{ 70, 96, 74, TerrainType.LOW_VEGETATION }, { 23, 49, 38, TerrainType.LOW_VEGETATION },
				{ 37, 64, 59, TerrainType.LOW_VEGETATION }, { 55, 70, 49, TerrainType.LOW_VEGETATION },
				{ 77, 92, 53, TerrainType.LOW_VEGETATION }, { 51, 72, 39, TerrainType.LOW_VEGETATION },
				{ 75, 91, 65, TerrainType.LOW_VEGETATION }, { 59, 77, 55, TerrainType.LOW_VEGETATION },
				{ 66, 86, 58, TerrainType.LOW_VEGETATION }, { 96, 116, 79, TerrainType.LOW_VEGETATION },
				{ 96, 116, 80, TerrainType.LOW_VEGETATION }, { 95, 100, 78, TerrainType.LOW_VEGETATION },
				{ 61, 69, 53, TerrainType.LOW_VEGETATION }, { 81, 96, 73, TerrainType.LOW_VEGETATION },
				{ 49, 65, 38, TerrainType.LOW_VEGETATION }, { 55, 67, 47, TerrainType.LOW_VEGETATION },
				{ 65, 92, 59, TerrainType.LOW_VEGETATION }, { 57, 76, 56, TerrainType.LOW_VEGETATION },
				{ 74, 90, 64, TerrainType.LOW_VEGETATION }, { 71, 93, 72, TerrainType.LOW_VEGETATION },
				{ 45, 74, 46, TerrainType.LOW_VEGETATION }, { 73, 85, 61, TerrainType.LOW_VEGETATION },
				{ 78, 88, 69, TerrainType.LOW_VEGETATION }, { 73, 84, 67, TerrainType.LOW_VEGETATION },
				{ 68, 80, 58, TerrainType.LOW_VEGETATION }, { 51, 71, 47, TerrainType.LOW_VEGETATION },
				{ 53, 70, 46, TerrainType.LOW_VEGETATION }, { 48, 67, 45, TerrainType.LOW_VEGETATION },
				{ 70, 81, 59, TerrainType.LOW_VEGETATION }, { 84, 95, 70, TerrainType.LOW_VEGETATION },
				{ 87, 92, 70, TerrainType.LOW_VEGETATION }, { 103, 104, 85, TerrainType.LOW_VEGETATION },
				{ 96, 99, 80, TerrainType.LOW_VEGETATION }, { 78, 80, 66, TerrainType.LOW_VEGETATION },
				{ 77, 84, 66, TerrainType.LOW_VEGETATION }, { 77, 87, 68, TerrainType.LOW_VEGETATION },
				{ 82, 90, 69, TerrainType.LOW_VEGETATION }, { 81, 93, 70, TerrainType.LOW_VEGETATION },
				{ 82, 90, 67, TerrainType.LOW_VEGETATION }, { 83, 91, 68, TerrainType.LOW_VEGETATION },
				{ 93, 114, 70, TerrainType.LOW_VEGETATION }, { 56, 79, 59, TerrainType.LOW_VEGETATION },
				{ 104, 114, 54, TerrainType.LOW_VEGETATION }, { 64, 88, 64, TerrainType.LOW_VEGETATION },
				{ 59, 79, 54, TerrainType.LOW_VEGETATION }, { 52, 74, 61, TerrainType.LOW_VEGETATION },
				{ 70, 88, 74, TerrainType.LOW_VEGETATION },

				// BARE_SOIL (29 samples)
				{ 108, 111, 103, TerrainType.BARE_SOIL }, { 131, 127, 108, TerrainType.BARE_SOIL },
				{ 120, 99, 76, TerrainType.BARE_SOIL }, { 138, 134, 122, TerrainType.BARE_SOIL },
				{ 101, 75, 44, TerrainType.BARE_SOIL }, { 188, 157, 156, TerrainType.BARE_SOIL },
				{ 169, 152, 123, TerrainType.BARE_SOIL }, { 91, 97, 70, TerrainType.BARE_SOIL },
				{ 97, 103, 77, TerrainType.BARE_SOIL }, { 127, 132, 92, TerrainType.BARE_SOIL },
				{ 115, 108, 89, TerrainType.BARE_SOIL }, { 72, 81, 51, TerrainType.BARE_SOIL },
				{ 97, 91, 73, TerrainType.BARE_SOIL }, { 125, 115, 97, TerrainType.BARE_SOIL },
				{ 90, 100, 83, TerrainType.BARE_SOIL }, { 128, 120, 106, TerrainType.BARE_SOIL },
				{ 103, 93, 83, TerrainType.BARE_SOIL }, { 179, 167, 154, TerrainType.BARE_SOIL },
				{ 112, 102, 90, TerrainType.BARE_SOIL },

				// CLEAR_PATH(6 samples)
				{ 175, 148, 127, TerrainType.CLEAR_PATH }, { 163, 152, 132, TerrainType.CLEAR_PATH },
				{ 123, 130, 95, TerrainType.CLEAR_PATH }, { 99, 106, 80, TerrainType.CLEAR_PATH },
				{ 105, 109, 87, TerrainType.CLEAR_PATH }, { 104, 107, 86, TerrainType.CLEAR_PATH }, };

		SAMPLES = new int[raw.length][3];
		LABELS = new int[raw.length];

		for (int i = 0; i < raw.length; i++) {
			SAMPLES[i][0] = (int) raw[i][0];
			SAMPLES[i][1] = (int) raw[i][1];
			SAMPLES[i][2] = (int) raw[i][2];
			LABELS[i] = ((TerrainType) raw[i][3]).ordinal();
		}
	}

	public static int size() {
		return SAMPLES.length;
	}
}