package UI;

import javafx.geometry.Insets;
import javafx.geometry.Pos;
import javafx.scene.control.Button;
import javafx.scene.control.ComboBox;
import javafx.scene.control.Label;
import javafx.scene.control.ListCell;
import javafx.scene.control.TextArea;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.scene.layout.BorderPane;
import javafx.scene.layout.StackPane;
import javafx.scene.layout.VBox;
import javafx.scene.text.Font;
import javafx.scene.text.FontWeight;
import javafx.stage.Stage;

/**
 * User Interface Class for interacting with the program
 */
public class TerrainClassUI {

	// Class controllers
	private Label mainLabel;
	private Button selectPhoto;
	private Button showMap;
	private Button calculateShortestPath;
	private Button classifyPath;
	private Button resetPoints;
	private Button clearMap;
	private Button heatmapBtn;
	private ComboBox<String> algorithmSelector;
	private BorderPane root;
	private TerrainController controller;
	private ImageView mapDisplayArea;
	private TextArea activityLog;
	private int startX = -1, startY = -1, endX = -1, endY = -1;
	private boolean startSelected;

	// Shared style strings
	private static final String BASE_COLOR = "#17967d";
	private static final String HOVER_COLOR = "#0e6654";
	private static final String PRESSED_COLOR = "#0e6654";

	public TerrainClassUI() {
		root = new BorderPane();
		applyBackgroundStyles();
		root.setTop(buildTopArea());
		root.setRight(buildMapDisplayArea());
		root.setBottom(buildActivityLog());
		root.setLeft(buildButtonControls()); // buttons created here — heatmapBtn is now non-null
		controller = new TerrainController(mapDisplayArea, activityLog, calculateShortestPath, classifyPath,
				heatmapBtn);
	}

	private VBox buildTopArea() {
		mainLabel = new Label(" TerraPath");
		mainLabel.setFont(Font.font("Segoe UI", FontWeight.BOLD, 35));
		mainLabel.setStyle("-fx-text-fill: white;");
		VBox labelArea = new VBox(mainLabel);
		labelArea.setAlignment(Pos.CENTER);
		labelArea.setPadding(new Insets(20, 0, 10, 0));
		return labelArea;
	}

	private StackPane buildMapDisplayArea() {
		javafx.scene.layout.Region background = new javafx.scene.layout.Region();
		background.setStyle("-fx-background-size: auto;" + "-fx-background-repeat: repeat;" + "-fx-opacity: 0.85;");

		mapDisplayArea = new ImageView();
		mapDisplayArea.setFitWidth(580);
		mapDisplayArea.setFitHeight(470);
		mapDisplayArea.setPreserveRatio(true);
		mapDisplayArea
				.setStyle("-fx-text-alignment: left;" + "-fx-text-fill: #00ff00;" + "-fx-background-color: #ffffff;"
						+ "-fx-border-color: #ffffff;" + "-fx-border-radius: 8px;" + "-fx-background-radius: 8px");

		StackPane mapPane = new StackPane();
		mapPane.setPrefWidth(500);
		mapPane.setPrefHeight(400);
		mapPane.setStyle("-fx-border-color: #ffffff;" + "-fx-border-width: 3px;" + "-fx-border-radius: 8px;");
		mapPane.getChildren().addAll(background, mapDisplayArea);
		BorderPane.setMargin(mapPane, new Insets(40, 40, 40, 20));

		mapDisplayArea.setOnMouseClicked(e -> {
			if (mapDisplayArea.getImage() == null) {
				activityLog.appendText("Please load a map first.\n");
				return;
			}

			Image img = mapDisplayArea.getImage();

			double viewWidth = mapDisplayArea.getBoundsInLocal().getWidth();
			double viewHeight = mapDisplayArea.getBoundsInLocal().getHeight();
			double imageWidth = img.getWidth();
			double imageHeight = img.getHeight();

			double scale = Math.min(viewWidth / imageWidth, viewHeight / imageHeight);
			double displayedWidth = imageWidth * scale;
			double displayedHeight = imageHeight * scale;

			double offsetX = (viewWidth - displayedWidth) / 2;
			double offsetY = (viewHeight - displayedHeight) / 2;

			double clickX = e.getX() - offsetX;
			double clickY = e.getY() - offsetY;

			if (clickX < 0 || clickY < 0 || clickX > displayedWidth || clickY > displayedHeight) {
				return;
			}

			int pixelX = (int) (clickX / scale);
			int pixelY = (int) (clickY / scale);

			if (!startSelected) {
				startX = pixelX;
				startY = pixelY;
				startSelected = true;
				controller.markStart(pixelX, pixelY);
				activityLog.appendText("Start point set: (" + pixelX + ", " + pixelY + ")\n");
			} else {
				endX = pixelX;
				endY = pixelY;
				startSelected = false;
				controller.markEnd(pixelX, pixelY);
				activityLog.appendText("End point set: (" + pixelX + ", " + pixelY + ")\n");
			}
		});

		return mapPane;
	}

	private VBox buildActivityLog() {
		activityLog = new TextArea();
		activityLog.setEditable(false);
		activityLog.setPrefHeight(150);
		activityLog.setPrefWidth(800);
		activityLog.setMaxWidth(800);
		activityLog.setStyle(
				"-fx-control-inner-background: #17967d;" + "-fx-text-fill: #ffffff;" + "-fx-border-color: #ffffff;"
						+ "-fx-border-width: 2px 0 0 0;" + "-fx-border-radius: 10px;" + "-fx-background-radius: 10px");
		VBox bottom = new VBox(5, activityLog);
		bottom.setPadding(new Insets(5, 10, 5, 10));
		bottom.setAlignment(Pos.CENTER);
		bottom.setStyle("-fx-background-color: rgba(0,0,0,0.4);");
		return bottom;
	}

	private VBox buildButtonControls() {
		// Buttons
		selectPhoto = createStyledButton("Select Map");
		showMap = createStyledButton("Display Map");
		calculateShortestPath = createStyledButton("Show the Optimal Path");
		classifyPath = createStyledButton("Classify Path Terrain");
		resetPoints = createStyledButton("Reset Points");
		clearMap = createStyledButton("Clear Map");
		heatmapBtn = createStyledButton("Generate Terrain Heatmap");

		// Algorithm ComboBox
		algorithmSelector = new ComboBox<>();
		algorithmSelector.getItems().addAll("Dijkstra", "A*");
		algorithmSelector.setValue("Dijkstra");
		algorithmSelector.setPrefWidth(300);
		styleComboBox(algorithmSelector);

		// Layout
		VBox buttonPanel = new VBox(15);
		buttonPanel.setAlignment(Pos.TOP_CENTER);
		buttonPanel.setPadding(new Insets(40, 20, 0, 20));
		buttonPanel.getChildren().addAll(selectPhoto, showMap, heatmapBtn, calculateShortestPath, classifyPath,
				resetPoints, clearMap, algorithmSelector);

		// Actions
		selectPhoto.setOnAction(e -> {
			Stage stage = (Stage) root.getScene().getWindow();
			controller.selectMap(stage);
		});

		showMap.setOnAction(e -> controller.displayMap());

		clearMap.setOnAction(e -> {
			controller.clearMap();
			startX = -1;
			startY = -1;
			endX = -1;
			endY = -1;
			startSelected = false;
			activityLog.appendText("Map cleared. Select a map or reset points to start again.\n");
		});

		calculateShortestPath.setOnAction(e -> {
			calculateShortestPath.setDisable(true);
			if (startX == -1 || endX == -1) {
				activityLog.appendText("Please click the map to set a start and end point first\n");
				calculateShortestPath.setDisable(false);
				return;
			}
			String algo = algorithmSelector.getValue();
			controller.runPathFinding(startX, startY, endX, endY, algo);
		});

		classifyPath.setOnAction(e -> {
			if (startX == -1 || endX == -1) {
				activityLog.appendText(" Please click the map to set a start and end point first\n");
				return;
			}
			classifyPath.setDisable(true);
			String algo = algorithmSelector.getValue();
			controller.runClassification();
		});

		heatmapBtn.setOnAction(e -> controller.drawHeatmap());

		resetPoints.setOnAction(e -> {
			startX = -1;
			startY = -1;
			endX = -1;
			endY = -1;
			startSelected = false;
			activityLog.appendText("Points reset. Click map to set new start and end.\n");
		});

		return buttonPanel;
	}

	// Styles the ComboBox match the buttons:

	private void styleComboBox(ComboBox<String> box) {
		String comboStyle = "-fx-background-color: " + BASE_COLOR + ";" + "-fx-text-fill: #FFFFFF;"
				+ "-fx-font-family: 'Arial';" + "-fx-font-size: 15px;" + "-fx-font-weight: bold;"
				+ "-fx-background-radius: 16px;" + "-fx-border-radius: 16px;" + "-fx-border-color: transparent;"
				+ "-fx-padding: 6px 12px;" + "-fx-effect: dropshadow(gaussian, rgba(0,0,0,0.5), 0, 0, 0, 4);";

		box.setStyle(comboStyle);

		// Style the arrow button inside the ComboBox
		box.skinProperty().addListener((obs, oldSkin, newSkin) -> {
			if (newSkin != null) {
				box.lookup(".arrow-button")
						.setStyle("-fx-background-color: transparent;" + "-fx-background-radius: 16px;");
				box.lookup(".arrow").setStyle("-fx-background-color: #FFFFFF;");
			}
		});

		// Style each item in the dropdown list
		box.setCellFactory(lv -> new ListCell<String>() {
			@Override
			protected void updateItem(String item, boolean empty) {
				super.updateItem(item, empty);
				if (empty || item == null) {
					setText(null);
					setStyle("");
				} else {
					setText(item);
					setStyle("-fx-background-color: " + BASE_COLOR + ";" + "-fx-text-fill: #FFFFFF;"
							+ "-fx-font-family: 'Arial';" + "-fx-font-size: 15px;" + "-fx-font-weight: bold;");
				}
			}
		});

		// Style the selected value shown in the box
		box.setButtonCell(new ListCell<String>() {
			@Override
			protected void updateItem(String item, boolean empty) {
				super.updateItem(item, empty);
				setText(empty || item == null ? null : item);
				setStyle("-fx-background-color: transparent;" + "-fx-text-fill: #FFFFFF;" + "-fx-font-family: 'Arial';"
						+ "-fx-font-size: 15px;" + "-fx-font-weight: bold;");
			}
		});
	}

	private Button createStyledButton(String buttonName) {
		Button button = new Button(buttonName);
		button.setPrefWidth(300);

		String style = "-fx-background-color: " + BASE_COLOR + ";" + "-fx-text-fill: #FFFFFF;"
				+ "-fx-font-family: 'Arial';" + "-fx-font-size: 15px;" + "-fx-font-weight: bold;"
				+ "-fx-background-radius: 16px;" + "-fx-border-radius: 16px;" + "-fx-padding: 13px 16px;"
				+ "-fx-border-color: transparent;" + "-fx-effect: dropshadow(gaussian, rgba(0,0,0,0.5), 0, 0, 0, 4);";

		String hoverStyle = "-fx-background-color: " + HOVER_COLOR + ";" + "-fx-text-fill: #FFFFFF;"
				+ "-fx-font-family: 'Arial';" + "-fx-font-size: 15px;" + "-fx-font-weight: bold;"
				+ "-fx-background-radius: 16px;" + "-fx-border-radius: 16px;" + "-fx-padding: 15px 16px 11px 16px;"
				+ "-fx-border-color: transparent;" + "-fx-effect: dropshadow(gaussian, rgba(0,0,0,0.5), 0, 0, 0, 4);";

		String pressedStyle = "-fx-background-color: " + PRESSED_COLOR + ";" + "-fx-text-fill: #FFFFFF;"
				+ "-fx-font-family: 'Arial';" + "-fx-font-size: 15px;" + "-fx-font-weight: bold;"
				+ "-fx-background-radius: 16px;" + "-fx-border-radius: 16px;" + "-fx-padding: 15px 16px 11px 16px;"
				+ "-fx-border-color: transparent;" + "-fx-effect: dropshadow(gaussian, rgba(0,0,0,0.1), 0, 0, 0, 1);";

		button.setStyle(style);
		button.setOnMouseEntered(e -> button.setStyle(hoverStyle));
		button.setOnMousePressed(e -> button.setStyle(pressedStyle));
		button.setOnMouseExited(e -> button.setStyle(style));
		button.setOnMouseReleased(e -> button.setStyle(hoverStyle));
		return button;
	}

	private void applyBackgroundStyles() {
		root.setStyle("-fx-background-image: url('file:backwork.jpeg');" + "-fx-background-size: cover;"
				+ "-fx-background-position: center;" + "-fx-background-repeat: no-repeat;");
	}

	public BorderPane getTerrainClassUI() {
		return root;
	}
}