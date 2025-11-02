//
//  AddWaterButtonsView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//
import SwiftUI

struct AddWaterButtonsView: View {
    var onAddAmount: (Int) -> Void
    var onRemoveAmount: (Int) -> Void
    var onAddCustom: () -> Void
    
    @State private var selectedQuantity: Int = 100
    
    var body: some View {
        VStack(spacing: 8) {
            
            HStack(spacing: 8) {
                
                HStack(spacing: 4) {
                    Button(action: {
                        onRemoveAmount(selectedQuantity)
                    }) {
                        // Ícone de menos com fundo azul
                        Image(systemName: "minus") // Ícone simples para o sinal
                            .font(.title2) // Tamanho do sinal
                            .foregroundColor(.white) // Cor do sinal (branco)
                            .frame(width: 38, height: 38) // Tamanho do círculo externo
                            .background(Circle().fill(Color.blue)) // Fundo azul em formato de círculo
                    }
                    
                    Text("100 ml")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                // Botão de Adicionar e texto de 200ml
                HStack(spacing: 4) {
                    Text("200 ml")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Button(action: {
                        onAddAmount(selectedQuantity)
                    }) {
                        // Ícone de mais com fundo azul
                        Image(systemName: "plus") // Ícone simples para o sinal
                            .font(.title2) // Tamanho do sinal
                            .foregroundColor(.white) // Cor do sinal (branco)
                            .frame(width: 38, height: 38) // Tamanho do círculo externo
                            .background(Circle().fill(Color.blue)) // Fundo azul em formato de círculo
                    }
                }
            }
            .padding(.horizontal)
            .frame(height: 52)
            .background(Color(.systemGray6))
            .clipShape(Capsule())
            
            Button(action: onAddCustom) {
                Text("Adicionar Personalizado")
                    .font(.headline)
                    .frame(minWidth: 0, maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .buttonStyle(.plain)
            .padding(.horizontal)
        }
        .padding(.bottom, 20)
    }
}

#Preview {
    AddWaterButtonsView(onAddAmount: { amount in
        print("Adicionou \(amount) ml")
    }, onRemoveAmount: { amount in
        print("Removeu \(amount) ml")
    }, onAddCustom: {
        print("Botão de Adicionar Personalizado tocado")
    })
    .padding()
    .previewLayout(.sizeThatFits)
}
