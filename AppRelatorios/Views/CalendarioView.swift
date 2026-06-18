//
//  CalendarioView.swift
//  AppRelatorios
//
//  Created by coltec on 21/05/26.
//

import Foundation
import SwiftUI

struct CalendarioView: View {
    @EnvironmentObject var gerenciador: GerenciadorTarefas
    
    @State private var dataSelecionada = Date()
    
    var tarefasDoDia: [Tarefa] {
        gerenciador.tarefas.filter { tarefa in
            Calendar.current.isDate(tarefa.dataLimite, inSameDayAs: dataSelecionada)
        }
    }
    
    var body: some View {
        VStack(spacing: 15) {
            Text("Calendário de Estudos")
                .font(.title2)
                .bold()
                .padding(.top)
     
            Text("Selecione uma data para visualizar as pendências programadas.")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            DatePicker("Selecione a data", selection: $dataSelecionada, displayedComponents: [.date])
                .datePickerStyle(GraphicalDatePickerStyle())
                .padding(.horizontal)
            
            Divider()
        
            VStack(alignment: .leading) {
                Text("Pendências do dia:")
                    .font(.headline)
                    .padding(.horizontal)
                
                if tarefasDoDia.isEmpty {

                    Text("Nenhuma atividade programada para esta data. Aproveite o descanso!")
                        .font(.callout)
                        .foregroundColor(.gray)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    List(tarefasDoDia) { tarefa in
                        TarefaRow(tarefa: tarefa)
                            .listRowSeparator(.hidden)
                    }
                    .listStyle(PlainListStyle())
                }
            }
            
            Spacer()
        }
    }
}
