
import { CommonModule } from '@angular/common';
import { Personaje } from '../../interfaces/personaje';
import { Component, EventEmitter, Input, Output } from '@angular/core';

@Component({
  selector: 'dbz-lista',
  standalone: false,
  styleUrl: 'lista.css',
  templateUrl: 'lista.html'
})
export class dbzLista {

  @Input('miLista')
  public listaPersonajes: Personaje[] = [
    { id: "Por definir", nombre: "Ninguno", fuerza: 0 }

  ];

  @Output()
  public onDeletePersonaje = new EventEmitter<string>();

  public borrarPersonaje(id:string): void {
    this.onDeletePersonaje.emit(id);
  }




}


