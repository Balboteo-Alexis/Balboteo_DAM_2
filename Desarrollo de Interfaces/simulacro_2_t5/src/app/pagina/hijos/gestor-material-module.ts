import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Resumen } from './resumen/resumen';
import { Listado } from './listado/listado';
import { Formulario } from './formulario/formulario';
import { Pagina } from '../pagina';
import { FormsModule } from '@angular/forms';

@NgModule({
  declarations: [Resumen,Listado,Formulario,Pagina],
  imports: [CommonModule,FormsModule],
  exports:[Pagina]
})
export class GestorMaterialModule {


}
