import { ComponentFixture, TestBed } from '@angular/core/testing';
import { ListaAvisos } from './lista-avisos';

describe('ListaAvisos', () => {
  let component: ListaAvisos;
  let fixture: ComponentFixture<ListaAvisos>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ListaAvisos],
    }).compileComponents();

    fixture = TestBed.createComponent(ListaAvisos);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
