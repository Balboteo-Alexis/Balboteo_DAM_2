package ejerciciosAprendizaje;

public class E1_2_Dos {

	public static void main(String[] args) {

		try {

			ProcessBuilder pb1 = new ProcessBuilder("notepad.exe");
			ProcessBuilder pb2 = new ProcessBuilder("mspaint.exe");

			Process p1 = pb1.start();

			long pid = p1.pid();

			System.out.println(pid);
			
			p1.waitFor();

			
			int salida = p1.exitValue();
			
			System.out.println(salida);
			
			Process p2 = pb2.start();
			
			p2.waitFor();
			
			System.out.println("Todos los procesos han termiando.");
			
			
			
			
		} catch (Exception e) {

			e.printStackTrace();

		}

	}

}
