import { Component } from '@angular/core';
import { DBZService } from '../services/dbz-services';

@Component({
  selector: 'app-dbz-main-page',
  standalone: false,
  templateUrl: 'main.page.html'
})


export class MainPage {
  constructor(
    public dbzService : DBZService
  ){}


}
