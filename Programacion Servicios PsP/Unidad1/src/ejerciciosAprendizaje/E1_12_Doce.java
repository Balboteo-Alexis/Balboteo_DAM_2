package ejerciciosAprendizaje;

import java.util.Scanner;
import java.io.File;

public class E1_12_Doce {

	public static void main(String[] args) {

		Scanner teclado = new Scanner(System.in);
		String comando;

		System.out.println("dame el comando deseado:");

		comando = teclado.nextLine();
		int i = 1;

		while (!comando.equals("salir")) {
			

			String[] separado = comando.split(" ");

			try {

				ProcessBuilder pb1 = new ProcessBuilder(separado);
				
				pb1.redirectError(new File("Error" + i +".txt"));
				pb1.redirectOutput(new File("Salida" + i +".txt"));
				

				Process p1 = pb1.start();
				
				System.out.println(p1.waitFor());

			} catch (Exception e) {

				e.printStackTrace();
			}

			System.out.println("dame el comando deseado:");

			comando = teclado.nextLine();
			
			i++;

		}
		
		
		teclado.close();

	}

}
