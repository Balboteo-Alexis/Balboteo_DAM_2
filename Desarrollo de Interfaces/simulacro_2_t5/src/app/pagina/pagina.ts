import { Component, Input } from '@angular/core';
import { ServiceModule } from './hijos/service/service-module-module';
import { Material } from './hijos/material';
import {v4 as generarId} from 'uuid';

@Component({
  
  selector: 'app-pagina',
  styleUrl: './pagina.css',
  templateUrl: './pagina.html',
  standalone: false
})
export class Pagina {

  constructor(private servicio: ServiceModule){}

  get materiales() {
    return this.servicio.materiales;
  }

  tituloResumen = '  Material disponible  ';

  recibir_material_nuevo (datos : {nombre : string; unidades_disponibles :number}){

    this.servicio.annadirMaterial(datos);
    
  }


  devolucion_material(id: string){

    this.servicio.devolver(id);

  }


  eliminar(id :string){


    this.servicio.eliminar(id);

  }


  get pilaEliminados(){

    return this.servicio.pila_eliminados;

  }


  re_eliminado(){

    this.servicio.recuperar_eliminado();

  }

}
