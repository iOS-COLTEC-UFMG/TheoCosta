//
//  RelatorioView.swift
//  AppRelatorios
//
//  Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI
import Charts


struct RelatorioView: View {
    @EnvironmentObject var gerenciador: GerenciadorTarefas
    
    @State private var tipoRelatorio = "Semanal"
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Meu Desempenho")
                .font(.largeTitle)
                .bold()
                .padding(.top)
            
        
            Picker("Período", selection: $tipoRelatorio) {
                Text("Diário").tag("Diário")
                Text("Semanal").tag("Semanal")
                Text("Mensal").tag("Mensal")
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(.horizontal)
            
            Chart {
                ForEach(gerenciador.obterDadosGrafico(periodo: tipoRelatorio), id: \.rotulo) { item in
                    BarMark(
                        x: .value("Período", item.rotulo),
                        y: .value("Tarefas Concluídas", item.quantidade)
                    )
                    .foregroundStyle(.blue.gradient)
                    .cornerRadius(5)
                }
            }
            .frame(height: 300)
            .padding()
            
            Spacer()
        }
    }
}
