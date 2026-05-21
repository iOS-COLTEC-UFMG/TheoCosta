//
//  RelatorioView.swift
//  AppRelatorios
//
//  Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI

struct RelatorioView: View {
    @State private var tipoRelatorio = "Selecione um período"
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Relatórios de Desempenho").font(.title2).bold()
            
            HStack {
                Button("Diário") { tipoRelatorio = "Relatório Diário" }
                Button("Semanal") { tipoRelatorio = "Relatório Semanal" }
                Button("Mensal") { tipoRelatorio = "Relatório Mensal" }
            }
            .buttonStyle(.bordered)
            
            Divider()
            
            VStack {
                Text(tipoRelatorio).font(.headline)
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.blue.opacity(0.1))
                    .frame(height: 200)
                    .overlay(Text("Gráfico de Progresso").foregroundColor(.blue))
            }
            .padding()
            
            Spacer()
        }
        .padding()
    }
}
