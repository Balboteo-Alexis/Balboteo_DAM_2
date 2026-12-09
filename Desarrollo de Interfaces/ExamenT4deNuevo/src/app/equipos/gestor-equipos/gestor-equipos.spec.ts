import { ComponentFixture, TestBed } from '@angular/core/testing';
import { GestorEquipos } from './gestor-equipos';

describe('GestorEquipos', () => {
  let component: GestorEquipos;
  let fixture: ComponentFixture<GestorEquipos>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [GestorEquipos],
    }).compileComponents();

    fixture = TestBed.createComponent(GestorEquipos);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
