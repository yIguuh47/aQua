//
//  NavigationBarView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//

import SwiftUI

struct NavigationBarView: View {
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, dd 'de' MMM"
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: Date())
    }
    
    var body: some View {
        NavigationView {
            TabView {
                
                aQuaHomeView()
                    .tabItem {
                        Label("Inicio", systemImage: "house.fill")
                    }
                
                StaticsView()
                    .tabItem {
                        Label("Estatísticas", systemImage: "chart.bar.fill")
                    }
                
                HistoricView()
                    .tabItem {
                        Label("Histórico", systemImage: "list.clipboard.fill")
                    }
                
            }
        }
    }
}

#Preview {
    NavigationView {
        NavigationBarView()
    }
}
