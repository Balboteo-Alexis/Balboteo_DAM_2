import { Component, signal } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { GestorAvisosModule } from './gestor-avisos/gestor-avisos-module';

@Component({
  imports: [GestorAvisosModule],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('examen_alexis_t5');
}
