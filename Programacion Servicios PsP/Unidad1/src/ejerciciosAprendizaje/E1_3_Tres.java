package ejerciciosAprendizaje;

public class E1_3_Tres {

	public static void main(String[] args) {

		try {

			ProcessBuilder pb1 = new ProcessBuilder("notepad.exe");
			Process p1 = pb1.start();

			System.out.println(p1.pid());

			if (p1.isAlive()) {

				System.out.println("Está activo");
			}
			
			
			Thread.sleep(5000);
			
			p1.destroy();
			
			p1.waitFor();
			
			if (p1.isAlive()) {

				System.out.println("Está activo");
			}else {
				System.out.println("No está activo");
			}
			
			System.err.println(p1.exitValue());
			
			
			
			

		} catch (Exception e) {

			e.printStackTrace();

		}

	}

}
