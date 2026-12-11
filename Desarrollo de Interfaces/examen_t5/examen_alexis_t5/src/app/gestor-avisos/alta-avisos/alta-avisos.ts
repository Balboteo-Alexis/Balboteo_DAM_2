import { Component, EventEmitter, Output } from '@angular/core';

@Component({
  
  selector: 'app-alta-avisos',
  styleUrl: './alta-avisos.css',
  templateUrl: './alta-avisos.html',
  standalone : false
})
export class AltaAvisos {

  asunto = '';
  prioridad: number = 0;
  avisoConsola = '';


  @Output() avisoCreado = new EventEmitter< {asunto: string; prioridad: number}  >();

  anadir(): void {
    const asunto = this.asunto.trim();
    const prioridad = this.prioridad;

    if (asunto.length < 1) {
      this.avisoConsola = 'asunto vacío';
      return;
    }

    if (prioridad === null || prioridad < 0 || prioridad < 6) {
      this.avisoConsola = 'Prioridad debe ser mayor a  cero y menor o igual a 5';
      return;
    }

  this.avisoConsola = '';
  this.avisoCreado.emit(  );
  this.asunto = '';
  this.prioridad = 0;
}

}
