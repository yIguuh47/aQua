//
//  aQuaHomeView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//

import SwiftUI

// MARK: - View Principal: Home

struct aQuaHomeView: View {
    @State private var waterConsumed: Int = 1200
    @State private var dailyGoal: Int = 2000
    @State private var showingCustomInput: Bool = false
    
    var body: some View {
        VStack {
            
            CustomToolbarView()
            
                    Spacer()
            HStack {
                Spacer()
                WaterProgressBarView(currentAmount: waterConsumed, goalAmount: dailyGoal)
                    .padding(.top, 80)
                    .padding(.bottom, 80)
                Spacer()
            }
            
            Spacer()
            
            AddWaterButtonsView(
                onAddAmount: { amount in
                    waterConsumed += amount
                }, onRemoveAmount: { amount in
                    waterConsumed -= amount
                }, onAddCustom: {
                    showingCustomInput = true
                }
            )
            Spacer()
        }
        .sheet(isPresented: $showingCustomInput) {
            CustomWaterInputView(isPresented: $showingCustomInput, onAdd: { amount in
                waterConsumed += amount
            })
        }
    }
}


#Preview {
    aQuaHomeView().preferredColorScheme(.light)
    //    aQuaHomeView().preferredColorScheme(.dark)
}
