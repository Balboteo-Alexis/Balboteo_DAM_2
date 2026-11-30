import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

import { MainPage } from './pages/main.page';
import { dbzLista } from './components/lista/lista';
import { AddPersonaje } from './components/addPersonaje/addPersonaje';

@NgModule({
  declarations: [
    MainPage,
    dbzLista,
    AddPersonaje
  ],
  imports: [
    CommonModule,
    FormsModule
  ],
  exports: [
    MainPage
  ]
})
export class DbzModule { }
