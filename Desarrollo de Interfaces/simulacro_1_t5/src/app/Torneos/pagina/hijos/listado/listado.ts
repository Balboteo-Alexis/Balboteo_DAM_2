import { Component, Input,Output,EventEmitter } from '@angular/core';
import { Torneo } from '../../../torneo';

@Component({
  selector: 'app-listado',
  styleUrl: './listado.css',
  templateUrl: './listado.html',
  standalone: false
})
export class Listado {

  @Input() listaRecibida: Torneo[] = [];


  @Output() eliminarTorneo = new EventEmitter<string>();

  @Output() annadirPlaza = new EventEmitter<string>();

  @Output() quitarPlaza = new EventEmitter<string>();
  
  @Output() duplicarTorneo  =new EventEmitter<string>();

  @Output() unaPlazaTodos = new EventEmitter<void>();
  

}
