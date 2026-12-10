import socket
import random

name = ""
# Lista de 5 frases
# Crear el socket
server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
# Asociar el socket a una dirección y puerto
server_socket.bind(('192.168.10.32', 5000))
# Escuchar las conexiones entrantes
server_socket.listen(1)
print("Servidor esperando conexiones en el puerto 5000...")
while True:
    # Aceptar una conexión
    client_socket, client_address = server_socket.accept()
    print(f"Conexión establecida con {client_address}")
    # Solicitar el nombre del cliente
    mensaje = "¿Cómo te llamas?"
    client_socket.sendall(mensaje.encode("utf-8"))  # Usar encode() para convertir a

    name = client_socket.recv(1024).decode("utf-8")
    frases = [
        f"No parece un dia adecuado {name}, pero mañana es finde",
        f"nunca olvido un mensaje {name},pero contigo hare una excepcion.",
        f"Eres un fenomeno {name}, la gloria te espera.",
        f"El futuro pertenece a {name} que cree en la belleza de sus sueños.",
        f"cambia de canal {name}, por aqui solo hay cosas aburridas!!",
    ]
    print(f"Nombre recibido: {name}")
    frase_aleatoria = random.choice(frases)
    # Mostrar la frase seleccionada
    print(frase_aleatoria)
    # Enviar un saludo al cliente
    greeting = f"¡Hola, {frase_aleatoria}!"
    client_socket.sendall(greeting.encode("utf-8"))
# Cerrar la conexión
    client_socket.close()
    
    
server_socket.close()  
