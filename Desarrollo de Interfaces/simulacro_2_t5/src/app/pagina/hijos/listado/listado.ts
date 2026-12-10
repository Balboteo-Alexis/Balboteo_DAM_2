import { Component, EventEmitter, Input, Output } from '@angular/core';
import { Material } from '../material';

@Component({
  
  selector: 'app-listado',
  styleUrl: './listado.css',
  templateUrl: './listado.html',
  standalone: false
})
export class Listado {

  @Input() pila_eliminados : Material [] = [];


  @Input() listaMaterial  : Material[]  =[];


  @Output() devolverMaterial  = new EventEmitter<string>();

  devolver(id:string): void{

    this.devolverMaterial.emit(id);

  }
  

  @Output() eliminarMaterial = new EventEmitter<string>();

  eliminar(id:string):void{

    this.eliminarMaterial.emit(id);

  }


  @Output() recuperarEliminado  = new EventEmitter<void>();




}
