import { Injectable } from '@angular/core';
import { Personaje } from '../interfaces/personaje';
import { v4 as uuid } from 'uuid';

@Injectable({ providedIn: 'root' })
export class DBZService {
  constructor() { }

  public personajes: Personaje[] = [

    { id: uuid(), nombre: "Jose", fuerza: 10000 },
    { id: uuid(), nombre: "Ramiro", fuerza: 500 },
    { id: uuid(), nombre: "Paola", fuerza: 10 },
    { id: uuid(), nombre: "Antonio", fuerza: 40000 },
    { id: uuid(), nombre: "Manolo", fuerza: 500 },
    { id: uuid(), nombre: "Sara", fuerza: 9999000 },
  ];

  public onNewPersonaje(personaje: Personaje): void {
    // this.personajes.push(personaje)
    this.personajes = [...this.personajes, personaje];

    console.log(this.personajes);

  }

  public deletePersonaje(id : string): void {
    console.log(this.personajes.filter(personaje => personaje.id === id));
    this.personajes = this.personajes.filter(personaje => personaje.id !== id);
  }


}
