import { Component } from '@angular/core';
import { Torneo } from '../torneo';
import { TorneosService } from '../services/torneos.service';

@Component({
  
  selector: 'app-pagina',
  styleUrl: './pagina.css',
  templateUrl: './pagina.html',
  standalone: false
})
export class Pagina {

  constructor(private torneosService: TorneosService) {}

  get torneos(): Torneo[] {
    return this.torneosService.torneos;
  }

  recibirTorneo(datos: { nombre: string; plazas: number }): void {
    this.torneosService.anadirTorneo(datos.nombre,datos.plazas);
  } 

  recibirId(id:string):void{

    this.torneosService.eliminarTorneo(id);

  }
  
  get hayTorneosEliminados(): boolean {
    return this.torneosService.pila_eliminados.length > 0;
  }

  recuperarTorneo(): void {
    this.torneosService.recuperar_ultimo_eliminado();
  }

  sumarPlaza(id: string): void {
  this.torneosService.annadirPlaza(id);
  }

  eliminarPlaza(id:string): void{
    this.torneosService.quitarPlaza(id);
  }

  duplicarTor(id:string){

    this.torneosService.duplicarTorneo(id);

  }

  unaPlaza(){
    this.torneosService.unaPlazaTodos();
  }


}
