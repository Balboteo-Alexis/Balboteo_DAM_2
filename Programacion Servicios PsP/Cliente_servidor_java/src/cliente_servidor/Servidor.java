package cliente_servidor;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.ServerSocket;
import java.net.Socket;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadLocalRandom;

public class Servidor {
	private static final int PORT = 1717;
	private static final int MAX_LENGTH = 512;
	private static final List<String> QUOTES = List.of("La simplicidad es el alma de la eficiencia.",
			"Primero haz que funcione, luego haz que sea correcto y rápido.",
			"El código limpio se lee como prosa bien escrita.");

	public static void main(String[] args) throws IOException {
		try (ServerSocket serverSocket = new ServerSocket(PORT);
				ExecutorService pool = Executors.newVirtualThreadPerTaskExecutor()) {
			System.out.println("Servidor QOTD TCP escuchando en el puerto " + PORT);
			while (true) {
				Socket client = serverSocket.accept();
				pool.submit(() -> handleClient(client));
			}
		}
	}

	private static void handleClient(Socket client) {
		try (client; PrintWriter out = new PrintWriter(client.getOutputStream(), true, StandardCharsets.UTF_8)) {
			String quote = QUOTES.get(ThreadLocalRandom.current().nextInt(QUOTES.size()));
			if (quote.length() > MAX_LENGTH) {
				quote = quote.substring(0, MAX_LENGTH);
			}
			out.println(quote);
		} catch (IOException e) {
			System.err.println("Error atendiendo cliente: " + e.getMessage());
		}
	}
}