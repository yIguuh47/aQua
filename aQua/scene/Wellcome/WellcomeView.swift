//
//  WellcomeView.swift
//  aQua
//
//  Created by Igor on 04/10/25.
//

import SwiftUI

struct WellcomeView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Vamos começar a se hidratar?")
                    .font(.title)
                    .fontWeight(.regular)
                    .foregroundColor(Color.blue.opacity(0.6))
            }
            .navigationTitle("Bem vindo")
            .foregroundColor(Color.blue.opacity(0.5))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.blue.opacity(0.1))
            .ignoresSafeArea(.all)
        }
    }
}

#Preview {
    WellcomeView()
}
