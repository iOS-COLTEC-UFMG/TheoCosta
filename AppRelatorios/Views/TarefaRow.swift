
//
//   TarefaRow.swift
//   AppRelatorios
//
//   Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI

struct TarefaRow: View {
    var tarefa: Tarefa
    @EnvironmentObject var gerenciador: GerenciadorTarefas
    
    var body: some View {
        HStack {
            Image(systemName: tarefa.isConcluida ? "checkmark.circle.fill" : "circle")
                .resizable()
                .frame(width: 24, height: 24)
                .foregroundColor(tarefa.isConcluida ? .green : .gray)
                .padding(.trailing, 8)
                .contentShape(Rectangle())
                .onTapGesture {
                    gerenciador.alternarConclusao(tarefa: tarefa)
                }
            
            VStack(alignment: .leading) {
                Text(tarefa.titulo)
                    .font(.headline)
                    .strikethrough(tarefa.isConcluida, color: .gray)
                    .foregroundColor(tarefa.isConcluida ? .gray : .primary)
                
                Text(tarefa.categoria)
                    .font(.caption2)
                    .foregroundColor(tarefa.cor)
            }
            Spacer()
        }
        .padding(.vertical, 5)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Tarefa: \(tarefa.titulo). Categoria: \(tarefa.categoria).")
        .accessibilityValue(tarefa.isConcluida ? "Concluída" : "Pendente")
        .accessibilityHint("Toque duas vezes para alterar o status de conclusão.")
    }
}
