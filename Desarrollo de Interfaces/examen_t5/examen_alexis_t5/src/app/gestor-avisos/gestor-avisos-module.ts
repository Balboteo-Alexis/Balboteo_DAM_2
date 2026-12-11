import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Pagina } from '../pagina/pagina';

import { AltaAvisos } from './alta-avisos/alta-avisos';
import { ListaAvisos } from './lista-avisos/lista-avisos';
import { MemoriaModule } from './memoria/avisos_service';
import { FormsModule } from '@angular/forms';

@NgModule({
  declarations: [Pagina,AltaAvisos,ListaAvisos],
  imports: [CommonModule,FormsModule],
  exports: [Pagina]
})
export class GestorAvisosModule {



}





