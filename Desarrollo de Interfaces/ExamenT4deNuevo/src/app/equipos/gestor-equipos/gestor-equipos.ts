import { Component } from '@angular/core';
import { Equipo } from '../equipo';

@Component({
  selector: 'app-gestor-equipos',
  styleUrl: './gestor-equipos.css',
  templateUrl: './gestor-equipos.html',
  standalone: false,
})
export class GestorEquipos {

  indice : number = 0;
  
  lista : Equipo[] = [

    {
      codigo:  'P01',
      nombre : 'Pórtatil',
      aula: 'A12',
      accesorios: ['Cargador', 'Ratón']

    },
    {
      codigo:  'T02',
      nombre : 'Tableta',
      aula: 'A14',
      accesorios: ['Lapiz']

    },
    {
      codigo:  'M03',
      nombre : 'Monitor',
      aula: 'A12',
      accesorios: ['HDMI', 'Soporte']

    }
  ]
  

  pila : Equipo[] = [];



  equipo_anterior() {

    this.indice --;
    
  } 
  equipo_siguiente() {

    this.indice ++;
    
  } 
  
  retirar() {

    
    let eliminado : Equipo = this.lista.splice(this.indice, 1)[0];

    this.pila.push(eliminado);
    if(this.indice > 0 && this.indice >= this.lista.length){
      this.indice--;
    }
    
    
  } 

  recuperar() {

    let recuperado = this.pila.pop();

    if (recuperado !== undefined) {
      this.lista.splice(this.indice, 0, recuperado);
    }



  }



}
