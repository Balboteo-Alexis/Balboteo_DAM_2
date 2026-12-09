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
        this.torneos = this.torneos.filter(torneo => torneo.id !== id);
        this.pila_eliminados.push(this.torneos.filter(torneo => torneo.id === id)[0]);
    }

    annadirPlaza(id:string): void{

        for (let index = 0; index < this.torneos.length; index++) {
            
            if(this.torneos[index].id === id){
                this.torneos[index].plazas++;
            }
            
        }
    

    }

    recuperar_ultimo_eliminado(): void{

        let torneo : Torneo | undefined = this.pila_eliminados.pop();
        if (torneo){
            this.torneos = [...this.torneos , torneo];
        }else{
            console.log('No se puede recuperar, porque la lista está vacía')
        }
        

    }
    


}