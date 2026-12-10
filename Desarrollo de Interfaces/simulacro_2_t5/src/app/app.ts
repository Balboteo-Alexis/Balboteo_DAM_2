import { Component, signal } from '@angular/core';
import { GestorMaterialModule } from './pagina/hijos/gestor-material-module';

@Component({
  imports: [GestorMaterialModule],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('simulacro_2_t5');
}
