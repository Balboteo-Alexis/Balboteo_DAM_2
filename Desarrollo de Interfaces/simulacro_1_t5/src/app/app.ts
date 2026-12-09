import { Component, signal } from '@angular/core';
import { TorneosModule } from './Torneos/torneos-module';

@Component({
  imports: [TorneosModule],
  selector: 'app-root',
  styleUrl: './app.css',
  templateUrl: './app.html',
})
export class App {
  protected readonly title = signal('simulacro_1_t5');
}
