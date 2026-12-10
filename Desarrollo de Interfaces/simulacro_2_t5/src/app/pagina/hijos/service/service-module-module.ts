import { Injectable, NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Material } from '../material';
import { v4 as generarId } from 'uuid';
import { filter } from 'rxjs';




@Injectable({
  providedIn: 'root'
})
export class ServiceModule {

  material_eliminado : Material | undefined = { id: '', nombre : '', unidades_disponibles : 0};

  pila_eliminados: Material[] = [];

  materiales : Material[] = [

    {
      id : 'b1',
      nombre : 'balones',
      unidades_disponibles :  4

    },
    {
      id : 'c2',
      nombre : 'conos',
      unidades_disponibles :  10

    },
    {
      id : 'r3',
      nombre : 'Raquetas',
      unidades_disponibles :  2

    }
    



  ]

  annadirMaterial(datos : {nombre:string , unidades_disponibles : number}){

    this.materiales = [ ...this.materiales , {id:generarId(),nombre: datos.nombre,unidades_disponibles : datos.unidades_disponibles}];

  }


  devolver(id : string){

    for (let index = 0; index < this.materiales.length; index++) {
        
      if (this.materiales[index].id == id) {
        
        this.materiales[index].unidades_disponibles++;
        this.materiales = [...this.materiales];
        return;
      }
      
      
      
    }


  }


  eliminar(id: string){

    this.material_eliminado  = this.materiales.find(material => material.id === id);
    if (this.material_eliminado == undefined ){

      return
    }

    this.materiales  = this.materiales.filter(material => material.id !== id);

    this.pila_eliminados.push(this.material_eliminado);

  }

  recuperar_eliminado(): void {
    const recuperado = this.pila_eliminados.pop();

    if (recuperado === undefined) {
      return;
    }

    this.materiales = [...this.materiales, recuperado];
  }
  

}
