import { Component } from '@angular/core';
import { MemoriaModule } from '../gestor-avisos/memoria/avisos_service';

@Component({
  
  selector: 'app-pagina',
  styleUrl: './pagina.css',
  templateUrl: './pagina.html',
  standalone : false
})
export class Pagina {

  constructor(private servicio: MemoriaModule){}

  get avisos() {
    return this.servicio.lista_avisos;
  }


  retirar_aviso(id:string){

    this.servicio.retirar_aviso(id);


  }

  nuevo_aviso(asunto: string, prioridad: number){

    this.servicio.nuevo_aviso(asunto, prioridad);


  }


}
