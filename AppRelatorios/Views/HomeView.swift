//
//  HomeView.swift
//  AppRelatorios
//
//  Created by coltec on 14/05/26.
//


import Foundation
import SwiftUI


struct HomeView: View {
    let tarefas = [
        Tarefa(id: 1, titulo: "Estudar Swift", categoria: "IOS", corNome: "blue"),
        Tarefa(id: 2, titulo: "Fazer atividade", categoria: "COLTEC", corNome: "orange"),
        Tarefa(id: 3, titulo: "Revisar aula", categoria: "PROVA", corNome: "gray")
    ]
    
    var body: some View {
        TabView {
            NavigationStack {
                List(tarefas) { tarefa in
                    TarefaRow(tarefa: tarefa)
                        .listRowSeparator(.hidden)
                }
                .listStyle(PlainListStyle())
                .navigationTitle("Minhas Tarefas")
                .toolbar {
                    NavigationLink(destination: NovaTarefaView()) {
                        Image(systemName: "plus.circle.fill").font(.title)
                    }
                }
            }
            .tabItem {
                Label("Tarefas", systemImage: "checklist")
            }
    
            CalendarioView()
                .tabItem {
                    Label("Calendário", systemImage: "calendar")
                }
            
            RelatorioView()
                .tabItem {
                    Label("Relatórios", systemImage: "chart.bar.fill")
                }
        }
    }
}
