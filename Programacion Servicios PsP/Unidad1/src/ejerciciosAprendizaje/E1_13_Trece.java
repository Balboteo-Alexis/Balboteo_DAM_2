package ejerciciosAprendizaje;

import java.time.LocalDateTime;
import java.io.FileWriter;

public class E1_13_Trece {

	public static void main(String[] args) {

		if (args.length != 0) {

			String trabajador = args[0];
			String[] clientes = { "Rosa", "Pepe", "Pedro", "Laura", "Diplodocus" };

			for (int i = 0; i < clientes.length; i++) {

				try {

					int tiempo = (int) ((Math.random() * 5) + 1);
					int num = (int) (Math.random() * clientes.length);

					Thread.sleep(tiempo * 1000);

					String mensaje = LocalDateTime.now() + " " + trabajador + " atendió a " + clientes[num]
							+ " durante " + tiempo + " segundos.";

					guardarRegistro(mensaje);

				} catch (InterruptedException e) {
					e.printStackTrace();
				}

			}

		} else {

			System.out.println("no hay argumentos");

		}

	}

	public static void guardarRegistro(String mensaje) {

		try {

			FileWriter fw = new FileWriter("registro.txt", true);
			fw.write(mensaje + "\n");
			fw.close();

		} catch (Exception e) {

			e.printStackTrace();

		}

	}

}
