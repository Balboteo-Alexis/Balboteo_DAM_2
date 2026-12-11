import { Component, EventEmitter, Input, Output } from '@angular/core';
import { Aviso } from '../aviso';

@Component({
  
  selector: 'app-lista-avisos',
  styleUrl: './lista-avisos.css',
  templateUrl: './lista-avisos.html',
  standalone : false
})
export class ListaAvisos {

  @Input() lista_avisos : Aviso[] = [];

  @Output() retirar_aviso= new EventEmitter<string>();

  public retirar(id: string):void{

    this.retirar_aviso.emit(id);
  }


}


