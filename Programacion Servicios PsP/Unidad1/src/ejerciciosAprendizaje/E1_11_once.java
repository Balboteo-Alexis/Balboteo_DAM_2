package ejerciciosAprendizaje;

import java.io.File;

public class E1_11_once {

	public static void main(String[] args) {

		if (args.length != 0) {

			try {

				ProcessBuilder pb1 = new ProcessBuilder(args);

				pb1.redirectOutput(new File("Saldas.txt"));
				pb1.redirectError(new File("Error.txt"));

				Process p1 = pb1.start();
				
				System.out.println(p1.waitFor());
				

			} catch (Exception e) {

				e.printStackTrace();
			}

		} else {
			System.out.println("sin argumentos");
		}

	}

}
