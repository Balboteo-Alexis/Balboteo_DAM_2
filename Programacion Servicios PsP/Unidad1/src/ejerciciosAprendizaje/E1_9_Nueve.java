package ejerciciosAprendizaje;

import java.io.BufferedReader;
import java.io.InputStreamReader;

public class E1_9_Nueve {

	public static void main(String[] args) {

		try {

			ProcessBuilder pb1 = new ProcessBuilder("ping", "-n", "3", "127.0.0.1");

			pb1.redirectErrorStream(true);

			Process p1 = pb1.start();
			
			InputStreamReader isr = new InputStreamReader(p1.getInputStream());
			BufferedReader br = new BufferedReader(isr);

			String linea;

			while ((linea = br.readLine()) != null) {

				System.out.println(linea);

			}

			br.close();
			System.out.println(p1.waitFor());
			
		} catch (Exception e) {

			e.printStackTrace();

		}

	}

}
