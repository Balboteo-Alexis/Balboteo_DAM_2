package ejerciciosAprendizaje;

public class E1_6_Seis {

	public static void main(String[] args) {

		if (args.length != 0) {

			try {

				ProcessBuilder pb1 = new ProcessBuilder("ping", "-n", "1", args[0]);

				Process p1 = pb1.start();

				if(p1.waitFor() == 0 ) {
					
					System.out.println("El servidor responde");
				}else {
					System.out.println("El sertvidor no responde");
				}

			} catch (Exception e) {

				e.printStackTrace();
			}

		} else {
			System.out.println("Sin argumentos.");
		}

	}

}
