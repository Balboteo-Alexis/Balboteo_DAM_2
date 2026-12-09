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

  get torneo_mas_plazas(): Torneo | undefined{

    if (this.torneos.length === 0) {
      return undefined;
    }


    let resultado : Torneo  = this.torneos[0];
    let resultado_plazas : number = this.torneos[0].plazas;

    for (let index = 1; index < this.torneos.length; index++) {
      
      if (this.torneos[index].plazas > resultado_plazas) {
        resultado_plazas = this.torneos[index].plazas;
        resultado = this.torneos[index];
      }
      
    }



    return resultado;

  }




}
