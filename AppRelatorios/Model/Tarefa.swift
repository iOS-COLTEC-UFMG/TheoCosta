//
//  Tarefa.swift
//  AppRelatorios
//
//  Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI


struct Tarefa: Hashable, Codable, Identifiable {
    var id: Int
    var titulo: String
    var categoria: String
    var corNome: String
    var isConcluida: Bool = false
    var dataCriacao: Date = Date()
    var dataConclusao: Date? = nil
    var dataLimite: Date
    
    var isAtrasada: Bool {
        return !isConcluida && Date() > dataLimite
    }
    
    var cor: Color {
      
        if isAtrasada {
            return .yellow
        }
        
        switch corNome {
        case "blue": return .blue
        case "orange": return .orange
        default: return .gray
        }
    }
}
