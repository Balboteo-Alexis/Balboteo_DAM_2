import { Component, Input} from '@angular/core';
import { Torneo } from '../../../torneo';


@Component({
  
  selector: 'app-resumen',
  styleUrl: './resumen.css',
  templateUrl: './resumen.html',
  standalone: false
})
export class Resumen {

  @Input() torneos: Torneo[] = [];
  

  get total_plazas(): number {
    let total = 0;

    for (const torneo of this.torneos) {
      total += torneo.plazas
    }

    return total;
  }


}
