import { Injectable } from '@angular/core';
import { Torneo } from '../torneo';
import { v4 as generarId } from 'uuid';

@Injectable({ providedIn: 'root' })
export class TorneosService {

    torneos: Torneo[] = [
        { id: 'a1', nombre: 'Ajedrez', plazas: 8 },
        { id: 'b2', nombre: 'Baloncesto 3x3', plazas: 16 },
        { id: 't3', nombre: 'Tenis de mesa', plazas: 12 },
        { id: 'b4', nombre: 'Bádminton', plazas: 10 }
    ];

    anadirTorneo(nombre: string, plazas: number): void {
        const nuevo: Torneo = {
            nombre: nombre,
            plazas: plazas,
            id : generarId()
        };

        this.torneos = [...this.torneos, nuevo];
    
    }


    eliminarTorneo(id: string): void {
        this.torneos = this.torneos.filter(torneo => torneo.id !== id);
    }
}