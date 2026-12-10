import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Sala } from './sala/sala';
import { Pagina } from '../pagina/pagina';

@NgModule({
  declarations: [Sala,Pagina],
  imports: [CommonModule],
  exports: [Pagina]
})
export class GestionButacasModule {}
