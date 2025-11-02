//
//  StaticsView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//

import SwiftUI

struct StaticsView: View {
    var body: some View {
        
        NavigationView {
            VStack {
                Text("Estatísticas")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }
            .navigationTitle("Estatísticas")
        }
        
    }
}

#Preview {
    StaticsView()
}
