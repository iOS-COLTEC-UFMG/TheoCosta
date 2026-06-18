
//
//   NovaTarefaView.swift
//   AppRelatorios
//
//   Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI

struct NovaTarefaView: View {
    @EnvironmentObject var gerenciador: GerenciadorTarefas
    @Environment(\.dismiss) var dismiss
    
    @State private var nome = ""
    @State private var materia = ""
    @State private var dataLimiteSelecionada = Date()
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Adicionar Atividade")
                .font(.headline)
                .padding(.top)
            
            TextField("Nome da tarefa", text: $nome)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            TextField("Matéria", text: $materia)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            DatePicker("Prazo Limite", selection: $dataLimiteSelecionada, displayedComponents: [.date, .hourAndMinute])
                .padding(.horizontal, 5)
            
            Button("Salvar Tarefa") {
                gerenciador.adicionarTarefa(titulo: nome, categoria: materia, prazo: dataLimiteSelecionada)
                dismiss()
            }
            .buttonStyle(.borderedProminent)
            .disabled(nome.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ||
                      materia.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            
            Spacer()
        }
        .padding()
    }
}
