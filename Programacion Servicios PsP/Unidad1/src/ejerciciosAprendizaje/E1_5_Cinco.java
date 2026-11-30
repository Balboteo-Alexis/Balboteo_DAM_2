package ejerciciosAprendizaje;

public class E1_5_Cinco {

	public static void main(String[] args) {

		if (args.length == 0) {

			System.out.println("No hay argumentos.");

		} else {

			try {

				ProcessBuilder pb1 = new ProcessBuilder(args[0]);

				Process p1 = pb1.start();

				System.out.println(p1.pid());

				System.out.println((p1.waitFor()));

			} catch (Exception e) {

				e.printStackTrace();
			}

		}

	}

}
