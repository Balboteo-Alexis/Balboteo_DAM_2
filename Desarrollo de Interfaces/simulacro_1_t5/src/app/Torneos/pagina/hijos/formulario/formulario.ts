import { Component,Output,EventEmitter } from '@angular/core';


@Component({
  selector: 'app-formulario',
  styleUrl: './formulario.css',
  templateUrl: './formulario.html',
  standalone: false
})
export class Formulario {
  nombre = '';
  plazas = 0;
  aviso = '';

  @Output() torneoCreado = new EventEmitter<{ nombre: string; plazas: number }>();

  anadirTorneo(): void {

    if (this.nombre.trim() === '') {
      this.aviso = 'Escribe el nombre del torneo.';
      return;
    } 
    

    if (!Number.isInteger(this.plazas) || this.plazas <= 0) {
      this.aviso = 'Las plazas deben ser un número entero mayor que cero.';
      return;
    }
    this.aviso = '';

    this.torneoCreado.emit({
      nombre: this.nombre.trim(),
      plazas: this.plazas
    });
    this.nombre = '';
    this.plazas = 0;

  }

  @Output() recuperarEliminado  = new EventEmitter<void>();




}