//
//  CustomWaterInputView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//

import SwiftUI

struct CustomWaterInputView: View {
    @Binding var isPresented: Bool
    var onAdd: (Int) -> Void
    @State private var customAmount: String = ""

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Quanto de água você bebeu?")
                    .font(.title2)
                    .fontWeight(.bold)

                TextField("Ex: 350 ml", text: $customAmount)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal, 40)

                Button("Adicionar") {
                    if let amount = Int(customAmount) {
                        onAdd(amount)
                        isPresented = false
                    }
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding(.horizontal, 40)

                Spacer()
            }
            .padding(.top, 40)
            .navigationTitle("Adicionar Personalizado")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancelar") {
                        isPresented = false
                    }
                }
            }
        }
    }
}

#Preview {
    // Variável @State para simular o binding
    @State var isShowingCustomInput = true
    
    // Agora o Preview funciona corretamente
    CustomWaterInputView(isPresented: $isShowingCustomInput, onAdd: { amount in
        print("Adicionou \(amount) ml (esta ação é apenas para o Preview)")
    })
}
