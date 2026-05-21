//
//  LoginView.swift
//  AppRelatorios
//
//  Created by coltec on 21/05/26.
//

import Foundation
import SwiftUI

struct LoginView: View {
    @State private var usuario = ""
    @State private var senha = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Image(systemName: "book.fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.blue)
                
                VStack(alignment: .leading) {
                    Text("Login").font(.title).bold()
                    TextField("Usuário", text: $usuario)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    SecureField("Senha", text: $senha)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding(.horizontal)
                
                
                NavigationLink(destination: HomeView().navigationBarBackButtonHidden(true)) {
                    Text("Entrar")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
            }
        }
    } 
}
