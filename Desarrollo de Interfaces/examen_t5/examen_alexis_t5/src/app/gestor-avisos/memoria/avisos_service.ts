import { Injectable,NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { v4 as generarId } from 'uuid';
import { Aviso } from '../aviso';



@Injectable({
  providedIn: 'root'
})
export class MemoriaModule {

  lista_avisos : Aviso[] = [

    {id: generarId(),asunto: 'Proyector sin señal ', prioridad: 2},
    {id: generarId(),asunto: 'Adaptador perdido', prioridad: 5},
    {id: generarId(),asunto: 'Proyector sin señal', prioridad: 4},


  ];

  retirar_aviso(id:string){

    for (let index = 0; index < this.lista_avisos.length; index++) {
      if(this.lista_avisos[index].id == id){

        console.log('Se ha eliminado el aviso con id: ', this.lista_avisos[index])

      }      
    }
    

    const nueva : Aviso[] = this.lista_avisos.filter(aviso => aviso.id !== id);
    this.lista_avisos = nueva;


  }



  nuevo_aviso(asunto: string, prioridad: number){

    const aviso_nuevo : Aviso = {id: generarId(), asunto : asunto, prioridad: prioridad};
    

    this.lista_avisos = [ ...this.lista_avisos , aviso_nuevo ];


  }



}


