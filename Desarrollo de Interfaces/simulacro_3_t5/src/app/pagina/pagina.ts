import { Component } from '@angular/core';
import { Butaca } from '../gestion-butacas/butacas';

@Component({
  selector: 'app-pagina',
  styleUrl: './pagina.css',
  templateUrl: './pagina.html',
  standalone: false
})
export class Pagina {
  filas: Butaca[][] = [
    [
      { id: 'A1', estado: 'libre' },
      { id: 'A2', estado: 'ocupada' },
      { id: 'A3', estado: 'libre' },
      { id: 'A4', estado: 'libre' }
    ],
    [
      { id: 'B1', estado: 'libre' },
      { id: 'B2', estado: 'libre' },
      { id: 'B3', estado: 'libre' },
      { id: 'B4', estado: 'libre' }
    ],
    [
      { id: 'C1', estado: 'libre' },
      { id: 'C2', estado: 'libre' },
      { id: 'C3', estado: 'libre' },
      { id: 'C4', estado: 'ocupada' }
    ]
  ];

  reservas: string[][] = [];
  aviso = '';
  mensaje = '';

  get seleccionadas(): Butaca[] {
    const seleccion: Butaca[] = [];

    for (const fila of this.filas) {
      for (const butaca of fila) {
        if (butaca.estado === 'seleccionada') {
          seleccion.push(butaca);
        }
      }
    }

    return seleccion;
  }

  get total(): number {
    let importe = 0;
    for (const butaca of this.seleccionadas) {
      importe += butaca.id.startsWith('A') ? 9 : 7;
    }
    return importe;
  }

  cambiarSeleccion(id: string): void {
    for (const fila of this.filas) {
      const butaca = fila.find(asiento => asiento.id === id);
      if (butaca === undefined || butaca.estado === 'ocupada') {
        continue;
      }

      if (butaca.estado === 'seleccionada') {
        butaca.estado = 'libre';
      } else {
        if (this.seleccionadas.length === 3) {
          this.aviso = 'Puedes seleccionar hasta tres butacas.';
          return;
        }
        butaca.estado = 'seleccionada';
      }

      this.filas = [...this.filas];
      this.aviso = '';
      return;
    }
  }

  cancelarSeleccion(): void {
    for (const butaca of this.seleccionadas) {
      butaca.estado = 'libre';
    }

    this.filas = [...this.filas];
    this.aviso = '';
  }

  confirmarReserva(): void {
    const seleccion = this.seleccionadas;
    if (seleccion.length === 0) {
      return;
    }

    const codigos: string[] = [];
    for (const butaca of seleccion) {
      butaca.estado = 'ocupada';
      codigos.push(butaca.id);
    }

    this.reservas.push(codigos);
    this.filas = [...this.filas];
    this.aviso = '';
    this.mensaje = 'Reserva confirmada: ' + codigos.join(', ');
  }

  deshacerReserva(): void {
    const ultimaReserva = this.reservas.pop();
    if (ultimaReserva === undefined) {
      return;
    }

    for (const fila of this.filas) {
      for (const butaca of fila) {
        if (ultimaReserva.includes(butaca.id)) {
          butaca.estado = 'libre';
        }
      }
    }

    this.filas = [...this.filas];
    this.mensaje = 'Reserva deshecha: ' + ultimaReserva.join(', ');
  }
}
