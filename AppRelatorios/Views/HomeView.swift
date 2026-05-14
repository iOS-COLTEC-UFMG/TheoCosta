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
        Tarefa(id: 1, titulo: "Estudar Swift", categoria: "TECNOLOGIA", corNome: "blue"),
        Tarefa(id: 2, titulo: "Fazer atividade de iOS", categoria: "EDUCAÇÃO", corNome: "orange"),
        Tarefa(id: 3, titulo: "Revisar aula", categoria: "FOCO", corNome: "gray")
    ]
    
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text("FLUXO DE TRABALHO").font(.caption).bold().foregroundColor(.blue)
                            Text("Minhas Tarefas").font(.largeTitle).bold()
                        }
                        Spacer()
                        Image(systemName: "person.crop.circle.fill").resizable().frame(width: 40, height: 40)
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text("Hoje").font(.title2).bold()
                            Spacer()
                            Text("3 PENDENTES").font(.caption2).bold().padding(6)
                                .background(Color(.systemGray5)).cornerRadius(8)
                        }
                        
                        ForEach(tarefas) { tarefa in
                            TarefaRow(tarefa: tarefa)
                        }
                    }
                    .padding().background(Color(.systemGray6).opacity(0.5)).cornerRadius(25).padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Image(systemName: "sparkles")
                        Text("SEU PROGRESSO").font(.caption)
                        Text("72%").font(.system(size: 40, weight: .bold))
                        Text("Você está à frente de sua meta semanal. Mantenha o foco editorial.")
                            .font(.footnote)
                    }
                    .padding(25)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(LinearGradient(colors: [.blue, .black], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .cornerRadius(25)
                    .padding(.horizontal)
                }
            }
            
            Button(action: {}) {
                Image(systemName: "plus").font(.title.bold()).foregroundColor(.white)
                    .frame(width: 60, height: 60).background(Color.blue).clipShape(Circle()).shadow(radius: 5)
            }.padding()
        }
    }
}
