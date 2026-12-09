import { Component, signal } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { EquiposModule } from './equipos/equipos-module';

@Component({
  imports: [RouterOutlet,EquiposModule],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('ExamenT4deNuevo');
}
