import { Component, EventEmitter, Output} from '@angular/core';


@Component({
  
  selector: 'app-formulario',
  styleUrl: './formulario.css',
  templateUrl: './formulario.html',
  standalone: false
})
export class Formulario {


  nombre:string = '';
  unidades_disponibles = 0;
  aviso : string = '';

  @Output() materialCreado = new EventEmitter<{nombre : string, unidades_disponibles : number}>();


  annadirMaterial():void{

    const nombreLimpio = this.nombre.trim();

    if (nombreLimpio.length < 3) {
      this.aviso = 'El nombre debe tener al menos 3 caracteres.';
      return;
    }

    this.aviso = '';
    this.materialCreado.emit({
      nombre: nombreLimpio,
      unidades_disponibles: this.unidades_disponibles
    });

  }



  

}
