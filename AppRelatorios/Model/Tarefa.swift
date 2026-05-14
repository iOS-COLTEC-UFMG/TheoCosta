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
    
    
    var cor: Color {
        switch corNome {
        case "blue": return .blue
        case "orange": return .orange
        default: return .gray
        }
    }
}
