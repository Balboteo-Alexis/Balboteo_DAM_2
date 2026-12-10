import { Component, Input } from '@angular/core';
import { Material } from '../material';

@Component({
  
  selector: 'app-resumen',
  styleUrl: './resumen.css',
  templateUrl: './resumen.html',
  standalone: false
})
export class Resumen {

  private tituloGuardado = 'Resumen de material';
  @Input()
  set tituloResumennn(valor:string){

    const texto = valor.trim();
    this.tituloGuardado = texto;

  }

  get titulo():string{

    return this.tituloGuardado;
  }


  @Input() lista : Material [] = [];


  get total_unidades(){
    
    let total : number  = 0 ;
    for (let index = 0; index < this.lista.length; index++) {
      
      total += this.lista[index].unidades_disponibles;
      
    }
    return total;

  }

  get material_mas_unidades(){

    let mayor  =0;
    let material : Material = {id: '',nombre: ' ', unidades_disponibles: 0};
    for (let index = 0; index < this.lista.length; index++) {
      
      if(this.lista[index].unidades_disponibles > mayor){

        mayor = this.lista[index].unidades_disponibles;

        material = this.lista[index];
      }
      
    }
    return material;
  }








}
