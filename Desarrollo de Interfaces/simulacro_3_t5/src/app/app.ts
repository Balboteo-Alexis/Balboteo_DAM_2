import { Component, signal } from '@angular/core';
import { GestionButacasModule } from './gestion-butacas/gestion-butacas-module';

@Component({
  imports: [GestionButacasModule],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('simulacro_3_t5');
}
