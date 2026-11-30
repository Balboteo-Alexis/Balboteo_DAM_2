import { Component, EventEmitter, OnInit, Output } from '@angular/core';
import { Personaje } from '../../interfaces/personaje';

@Component({
  selector: 'addPersonaje',
  templateUrl: 'addPersonaje.html',
  styleUrl: 'addPersonaje.css',
  standalone: false
})

export class AddPersonaje {





  @Output()
  public onNewPersonaje: EventEmitter<Personaje> = new EventEmitter();




  public personaje: Personaje = {

    nombre: '',
    fuerza: 0

  };

  public addPersonaje(): void {
    debugger;
    console.log(this.personaje);
    if (this.personaje.nombre.length === 0) return;

    this.onNewPersonaje.emit(this.personaje);

    this.personaje = {
      nombre : '',
      fuerza : 0,
    }

  }



}
