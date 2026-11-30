package ejerciciosAprendizaje;

public class E1_4_Cuatro {

	public static void main(String[] args) {

		
		try {
			
			
			ProcessBuilder pb1 = new ProcessBuilder("notepad.exe");
			ProcessBuilder pb2 = new ProcessBuilder("mspaint.exe");
			
			Process p1  =pb1.start();
			Process p2  =pb2.start();
			
			
			System.out.println(p1.pid()  + " " + p2.pid());
			
			Thread.sleep(10000);
			
			if (p1.isAlive()) {

				System.out.println("Está activo el 1");
				p1.destroy();
			}
			if (p2.isAlive()) {

				System.out.println("Está activo el 2");
				p2.destroy();
			}
			
			p1.waitFor();
			p2.waitFor();
			
			System.out.println(p1.exitValue() + " " +p2.exitValue());
			
			
			
			
			
			
			
			
		} catch (Exception e) {
			e.printStackTrace();
		
		}
		
		
		
		
		
	}

}
