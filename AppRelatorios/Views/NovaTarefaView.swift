//
//  NovaTarefaView.swift
//  AppRelatorios
//
//  Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI

struct NovaTarefaView: View {
    @State private var nome = ""
    @State private var materia = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Adicionar Atividade").font(.headline)
            
            TextField("Nome da tarefa", text: $nome)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            TextField("Matéria", text: $materia)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            Button("Salvar Tarefa") {
            
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
        .padding()
    } 
}
