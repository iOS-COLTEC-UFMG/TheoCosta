//
//  CalendarioView.swift
//  AppRelatorios
//
//  Created by coltec on 21/05/26.
//

import Foundation
import SwiftUI

struct CalendarioView: View {
    @State private var dataSelecionada = Date()
    
    var body: some View {
        VStack {
            Text("Calendário de Estudos").font(.title2).bold()
            
            DatePicker("Selecione a data", selection: $dataSelecionada, displayedComponents: [.date])
                .datePickerStyle(GraphicalDatePickerStyle())
                .padding()
            
            Spacer()
        }
    }
}
