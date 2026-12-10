import { Injectable } from '@angular/core';
import { Torneo } from '../torneo';
import { v4 as generarId } from 'uuid';

@Injectable({ providedIn: 'root' })
export class TorneosService {

    pila_eliminados : Torneo[] = [];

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
        const torneoEliminado = this.torneos.find(torneo => torneo.id === id);
        if (!torneoEliminado) {
            return;
        }

        this.pila_eliminados.push(torneoEliminado);
        this.torneos = this.torneos.filter(torneo => torneo.id !== id);
    }

    annadirPlaza(id:string): void{

        for (let index = 0; index < this.torneos.length; index++) {
            
            if(this.torneos[index].id === id){
                this.torneos[index].plazas++;
            }
            
        }
        this.torneos = [...this.torneos];

    }

    recuperar_ultimo_eliminado(): void {
        const torneo = this.pila_eliminados.pop();
        if (torneo) {
            this.torneos = [...this.torneos, torneo];
        }
    }

    quitarPlaza(id:string): void{

        for (let index = 0; index < this.torneos.length; index++) {
            
            if (this.torneos[index].id === id) {
                this.torneos[index].plazas --;
            }
            
        }
        this.torneos = [...this.torneos];
    }


    duplicarTorneo(id: string){

        for (let index = 0; index < this.torneos.length; index++) {
            if (this.torneos[index].id === id) {
                
                this.anadirTorneo(this.torneos[index].nombre + " (copia)",this.torneos[index].plazas)
                return;
            }
            
        }

    }

    unaPlazaTodos(){

        for (let index = 0; index < this.torneos.length; index++) {

            this.torneos[index].plazas ++;

        }

        this.torneos = [...this.torneos];
    }


}