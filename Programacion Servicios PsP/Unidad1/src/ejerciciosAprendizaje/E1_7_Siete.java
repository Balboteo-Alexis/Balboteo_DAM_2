package ejerciciosAprendizaje;

public class E1_7_Siete {

	public static void main(String[] args) {

		if (args.length != 0) {

			try {
				
				ProcessBuilder pb1 = new ProcessBuilder(args);
				Process p1 = pb1.start();
				
				System.out.println(p1.pid());
				System.out.println(p1.waitFor());
				
				
			} catch (Exception e) {

				e.printStackTrace();
			}

		} else {
			System.out.println("Sin argumentos.");
		}
		
		
		
	}

}
