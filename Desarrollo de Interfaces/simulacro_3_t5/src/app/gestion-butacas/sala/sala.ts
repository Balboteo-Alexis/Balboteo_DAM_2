import { Component, EventEmitter, Input, Output } from '@angular/core';
import { Butaca } from '../butacas';

@Component({
  selector: 'app-sala',
  styleUrl: './sala.css',
  templateUrl: './sala.html',
  standalone: false
})
export class Sala {
  @Input() filas: Butaca[][] = [];
  @Output() butacaPulsada = new EventEmitter<string>();
}
