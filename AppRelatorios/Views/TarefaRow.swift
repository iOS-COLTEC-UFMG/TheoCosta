//
//  TarefaRow.swift
//  AppRelatorios
//
//  Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI

struct TarefaRow: View {
    var tarefa: Tarefa
    
    var body: some View {
        HStack {
            Circle()
                .stroke(Color.gray, lineWidth: 2)
                .frame(width: 22, height: 22)
            VStack(alignment: .leading) {
                Text(tarefa.titulo)
                    .font(.headline)
                Text(tarefa.categoria)
                    .font(.caption2)
                    .foregroundColor(tarefa.cor)
            }
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
    }
}
