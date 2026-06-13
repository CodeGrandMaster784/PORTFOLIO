import UI.TerrainClassUI;
import javafx.application.Application;
import javafx.scene.Scene;
import javafx.stage.Stage;

public class main extends Application {

	public static void main(String[] args) {
		// TODO Auto-generated method stub

		launch(args);
		
	}

	@Override
	public void start(Stage primaryStage) throws Exception {
		// TODO Auto-generated method stub
		TerrainClassUI TUI = new TerrainClassUI();
		Scene s = new Scene(TUI.getTerrainClassUI(),1280,800);
		primaryStage.setScene(s);
		primaryStage.setTitle("TerraPath");
		primaryStage.setMaximized(true);
		primaryStage.show();
		

	}




}
