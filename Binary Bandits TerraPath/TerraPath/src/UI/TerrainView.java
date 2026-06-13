package UI;

import java.awt.AlphaComposite;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;

import DSA.Node;
import DSA.TerrainGraph;
import model.TerrainType;

/**
 * Draws a terrain classification heatmap onto a BufferedImage.
 *
 * Each block in the graph is coloured by its TerrainType, overlaid at 45%
 * opacity so the original satellite image remains visible underneath. This
 * makes the graph structure directly visible on the map.
 */
public class TerrainView {

	/**
	 * Paints a terrain heatmap onto a copy of the source image and returns it. The
	 * original image is not modified.
	 *
	 * @param source    the base image to draw on top of
	 * @param graph     the TerrainGraph whose nodes carry terrain classifications
	 * @param blockSize the pixel size of each graph block (must match graph's
	 *                  blockSize)
	 * @return a new BufferedImage with the heatmap overlay applied
	 */
	public static BufferedImage drawHeatmap(BufferedImage source, TerrainGraph graph, int blockSize) {
		// Copy the source so we don't destroy the original
		BufferedImage result = new BufferedImage(source.getWidth(), source.getHeight(), BufferedImage.TYPE_INT_ARGB);
		Graphics2D g2d = result.createGraphics();
		g2d.drawImage(source, 0, 0, null);

		// Draw each node block as a semi-transparent coloured rectangle
		g2d.setComposite(AlphaComposite.getInstance(AlphaComposite.SRC_OVER, 0.55f));

		for (int i = 0; i < graph.getNodes().size(); i++) {
			Node n = graph.getNodes().get(i);
			g2d.setColor(getAwtColor(n.getTerrainType()));

			int px = n.getX() * blockSize;
			int py = n.getY() * blockSize;

			// Clip to image bounds
			int drawW = Math.min(blockSize, source.getWidth() - px);
			int drawH = Math.min(blockSize, source.getHeight() - py);
			if (drawW > 0 && drawH > 0) {
				g2d.fillRect(px, py, drawW, drawH);
			}
		}

		g2d.dispose();
		return result;
	}

	/**
	 * Maps a TerrainType to its AWT display colour.
	 */
	private static java.awt.Color getAwtColor(TerrainType type) {
		switch (type) {
		case WATER:
			return new java.awt.Color(30, 144, 255); // dodger blue
		case BUILDING:
			return new java.awt.Color(128, 128, 128); // grey
		case ROAD:
			return new java.awt.Color(80, 80, 80); // dark grey
		case ROCKY:
			return new java.awt.Color(139, 119, 101); // brown-grey
		case UNKNOWN:
			return new java.awt.Color(255, 255, 255); // white
		case TALL_VEGETATION:
			return new java.awt.Color(34, 139, 34); // forest green
		case SAND:
			return new java.awt.Color(238, 203, 173); // pale sand
		case LOW_VEGETATION:
			return new java.awt.Color(124, 252, 0); // lawn green
		case BARE_SOIL:
			return new java.awt.Color(210, 180, 140); // tan
		case CLEAR_PATH:
			return new java.awt.Color(222, 184, 135); // light tan
		default:
			return new java.awt.Color(255, 255, 255); // white
		}
	}
}