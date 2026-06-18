//
//   HomeView.swift
//   AppRelatorios
//
//   Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI

struct HomeView: View {
    @EnvironmentObject var gerenciador: GerenciadorTarefas
    @State private var abaSelecionada = 1
    
    var body: some View {
        TabView(selection: $abaSelecionada) {
            Group {
                if gerenciador.tarefas.isEmpty {
                    VStack(spacing: 15) {
                        Image(systemName: "tray.and.arrow.down")
                            .font(.largeTitle)
                            .foregroundColor(.gray)
                        Text("Nenhuma tarefa por aqui!")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List(gerenciador.tarefas) { tarefa in
                        TarefaRow(tarefa: tarefa)
                            .listRowSeparator(.hidden)
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .tabItem { Label("Tarefas", systemImage: "checklist") }
            .tag(1)
            
            CalendarioView()
                .tabItem { Label("Calendário", systemImage: "calendar") }
                .tag(2)
            
            RelatorioView()
                .tabItem { Label("Relatórios", systemImage: "chart.bar.fill") }
                .tag(3)
        }
        .navigationTitle(tituloDaAba)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            if abaSelecionada == 1 {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: NovaTarefaView()) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                    }
                    .accessibilityLabel("Adicionar nova tarefa")
                }
            }
        }
    }
    
    var tituloDaAba: String {
        switch abaSelecionada {
        case 1: return "Minhas Tarefas"
        case 2: return "Calendário"
        case 3: return "Relatórios"
        default: return "Tarefas"
        }
    }
}
