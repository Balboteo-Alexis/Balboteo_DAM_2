import os
def check_file_exists(filepath):
   return os.path.isfile(filepath)
# Example usage
file_path = 'hola.txt'
if check_file_exists(file_path):
   print(f"'{file_path}' existe.")
   i=0
else:
   print(f"'{file_path}'  no existe.")
   i=1

print("\nEl resultado es ",i)
exit (i)

