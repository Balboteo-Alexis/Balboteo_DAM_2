package ejerciciosAprendizaje;

import java.io.BufferedReader;
import java.io.InputStreamReader;

public class E1_10_Diez {

	public static void main(String[] args) {

		try {

			ProcessBuilder pb1 = new ProcessBuilder("python", "frases.py");
			ProcessBuilder pb2 = new ProcessBuilder("python", "hayfichero.py");

			pb1.redirectErrorStream(true);
			pb2.redirectErrorStream(true);

			Process p1 = pb1.start();
			Process p2 = pb2.start();

			InputStreamReader isr1 = new InputStreamReader(p1.getInputStream());
			BufferedReader br1 = new BufferedReader(isr1);
			
			InputStreamReader isr2 = new InputStreamReader(p2.getInputStream());
			BufferedReader br2 = new BufferedReader(isr2);

			String linea;

			System.out.println("frase:");
			while ((linea = br1.readLine()) != null) {

				System.out.println(linea);

			}
			System.out.println("Fichero:");
			while ((linea = br2.readLine()) != null) {

				System.out.println(linea);

			}

			br1.close();
			br2.close();
			System.out.println(p1.waitFor());
			System.out.println(p2.waitFor());

		} catch (Exception e) {

			e.printStackTrace();

		}

	}

}
