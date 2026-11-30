package ejerciciosAprendizaje;

public class E1_1_Uno {

	public static void main(String[] args) {

		
		try {
			
			ProcessBuilder pb1 = new ProcessBuilder("calc.exe");
			ProcessBuilder pb2 = new ProcessBuilder("mspaint.exe");
			ProcessBuilder pb3 = new ProcessBuilder("notepad.exe");

			Process p1 = pb1.start();
			Process p2 = pb2.start();
			Process p3 = pb3.start();
			
			
			System.out.println("Procesos lanzados correctamente.");
			
			
		} catch (Exception e1) {

			e1.printStackTrace();
		
		}
		
		
		
	}

}
