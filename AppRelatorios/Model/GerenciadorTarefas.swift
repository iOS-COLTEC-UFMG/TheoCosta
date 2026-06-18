
//
//   GerenciadorTarefas.swift
//   AppRelatorios
//
//   Created by coltec on 28/05/26.
//

import Foundation
import SwiftUI


class GerenciadorTarefas: ObservableObject {
    @Published var tarefas: [Tarefa] = []
    
    init() {
        let hoje = Date()
        let ontem = Calendar.current.date(byAdding: .day, value: -1, to: hoje)!
        let amanha = Calendar.current.date(byAdding: .day, value: 1, to: hoje)!
        
        tarefas = [
            Tarefa(id: 1, titulo: "Entregar Redação", categoria: "PORTUGUÊS", corNome: "orange", isConcluida: true, dataCriacao: hoje, dataConclusao: hoje, dataLimite: hoje),
            Tarefa(id: 2, titulo: "Estudar Swift e SwiftUI", categoria: "INFORMÁTICA", corNome: "blue", isConcluida: true, dataCriacao: ontem, dataConclusao: ontem, dataLimite: amanha),
            Tarefa(id: 3, titulo: "Resolver exercícios de Física", categoria: "EXATAS", corNome: "gray", isConcluida: false, dataCriacao: ontem, dataConclusao: nil, dataLimite: ontem)
        ]
    }
    
    func adicionarTarefa(titulo: String, categoria: String, prazo: Date) {
        let novaTarefa = Tarefa(id: Int.random(in: 100...9999), titulo: titulo, categoria: categoria, corNome: "blue", dataLimite: prazo)
        tarefas.append(novaTarefa)
    }
    
    func alternarConclusao(tarefa: Tarefa) {
        if let index = tarefas.firstIndex(where: { $0.id == tarefa.id }) {
            tarefas[index].isConcluida.toggle()
            if tarefas[index].isConcluida {
                tarefas[index].dataConclusao = Date()
            } else {
                tarefas[index].dataConclusao = nil
            }
        }
    }
    
    func obterDadosGrafico(periodo: String) -> [(rotulo: String, quantidade: Int)] {
        let concluidas = tarefas.filter { $0.isConcluida && $0.dataConclusao != nil }
        let calendario = Calendar.current
        var contagem = [Int: Int]()
        var contagemTexto = [String: Int]()
        
        if periodo == "Semanal" {
            for tarefa in concluidas {
                let diaSemana = calendario.component(.weekday, from: tarefa.dataConclusao!)
                contagem[diaSemana, default: 0] += 1
            }
            return [
                (rotulo: "Dom", quantidade: contagem[1] ?? 0),
                (rotulo: "Seg", quantidade: contagem[2] ?? 0),
                (rotulo: "Ter", quantidade: contagem[3] ?? 0),
                (rotulo: "Qua", quantidade: contagem[4] ?? 0),
                (rotulo: "Qui", quantidade: contagem[5] ?? 0),
                (rotulo: "Sex", quantidade: contagem[6] ?? 0),
                (rotulo: "Sáb", quantidade: contagem[7] ?? 0)
            ]
        } else if periodo == "Mensal" {
            for tarefa in concluidas {
                let semana = calendario.component(.weekOfMonth, from: tarefa.dataConclusao!)
                contagem[semana, default: 0] += 1
            }
            return [
                (rotulo: "Sem 1", quantidade: contagem[1] ?? 0),
                (rotulo: "Sem 2", quantidade: contagem[2] ?? 0),
                (rotulo: "Sem 3", quantidade: contagem[3] ?? 0),
                (rotulo: "Sem 4", quantidade: contagem[4] ?? 0),
                (rotulo: "Sem 5", quantidade: contagem[5] ?? 0)
            ]
        } else {
            for tarefa in concluidas {
                if calendario.isDateInToday(tarefa.dataConclusao!) {
                    let hora = calendario.component(.hour, from: tarefa.dataConclusao!)
                    if hora < 12 { contagemTexto["Manhã", default: 0] += 1 }
                    else if hora < 18 { contagemTexto["Tarde", default: 0] += 1 }
                    else { contagemTexto["Noite", default: 0] += 1 }
                }
            }
            return [
                (rotulo: "Manhã", quantidade: contagemTexto["Manhã"] ?? 0),
                (rotulo: "Tarde", quantidade: contagemTexto["Tarde"] ?? 0),
                (rotulo: "Noite", quantidade: contagemTexto["Noite"] ?? 0)
            ]
        }
    }
}
