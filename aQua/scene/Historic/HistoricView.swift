//
//  HistoricView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//

import SwiftUI

struct HistoricView: View {
    var body: some View {
        
        NavigationView {
            VStack {
                Text("Histórico")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }
            .navigationTitle("Histórico")
        }
        
    }
}

#Preview {
    HistoricView()
}
