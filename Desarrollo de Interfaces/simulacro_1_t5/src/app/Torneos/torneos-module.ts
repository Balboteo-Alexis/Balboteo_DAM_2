import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Pagina } from './pagina/pagina';
import { Formulario } from './pagina/hijos/formulario/formulario';
import { Listado } from './pagina/hijos/listado/listado';
import { Resumen } from './pagina/hijos/resumen/resumen';

@NgModule({
  declarations: [Pagina,Formulario,Listado,Resumen],
  imports: [CommonModule,FormsModule],
  exports: [Pagina]
})
export class TorneosModule {










}
