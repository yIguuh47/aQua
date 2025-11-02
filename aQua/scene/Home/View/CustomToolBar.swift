//
//  CustomToolBar.swift
//  aQua
//
//  Created by Igor on 19/09/25.
//

import SwiftUI

struct CustomToolbarView: View {
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, dd 'de' MMM"
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: Date())
    }
    
    var body: some View {
        HStack {
            // Botão de Configurações
            Button { /* Ação para configurações */ } label: {
                Image(systemName: "gearshape")
                    .font(.title2)
            }
            
            Spacer()
            
            // Título central com a data
            VStack {
                Text("Hoje")
                    .font(.headline)
                    .fontWeight(.bold)
                Text(formattedDate)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Botão de Calendário
            Button { /* Ação para calendário */ } label: {
                Image(systemName: "calendar")
                    .font(.title2)
            }
        }
        .padding(.horizontal)
        .padding(.top, 10) // Adicione um espaçamento superior para não ficar colado na borda
    }
}

#Preview {
    CustomToolbarView()
}
