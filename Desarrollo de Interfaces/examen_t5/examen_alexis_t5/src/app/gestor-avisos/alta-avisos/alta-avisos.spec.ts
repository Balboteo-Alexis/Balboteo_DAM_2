import { ComponentFixture, TestBed } from '@angular/core/testing';
import { AltaAvisos } from './alta-avisos';

describe('AltaAvisos', () => {
  let component: AltaAvisos;
  let fixture: ComponentFixture<AltaAvisos>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [AltaAvisos],
    }).compileComponents();

    fixture = TestBed.createComponent(AltaAvisos);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
