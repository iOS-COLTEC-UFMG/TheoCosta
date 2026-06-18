//
//  AppRelatoriosApp.swift
//  AppRelatorios
//
//  Created by coltec on 14/05/26.
//

import Foundation
import SwiftUI


@main
struct AppRelatoriosApp: App {

    @StateObject var gerenciador = GerenciadorTarefas()
    
    var body: some Scene {
        WindowGroup {
            LoginView()
            
                .environmentObject(gerenciador)
        }
    }
}
