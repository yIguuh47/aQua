//
//  aQuaHomeView.swift
//  aQua
//
//  Created by Igor on 17/09/25.
//

import SwiftUI

// MARK: - View Principal: Home

struct aQuaHomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        VStack {
            
            CustomToolbarView()
            
                    Spacer()
            HStack {
                Spacer()
                WaterProgressBarView(currentAmount: viewModel.waterConsumed, goalAmount: viewModel.dailyGoal)
                    .padding(.top, 80)
                    .padding(.bottom, 80)
                Spacer()
            }
            
            Spacer()
            
            AddWaterButtonsView(
                onAddAmount: { amount in
                    viewModel.waterConsumed += amount
                }, onRemoveAmount: { amount in
                    viewModel.waterConsumed -= amount
                }, onAddCustom: {
                    viewModel.showingCustomInput = true
                }
            )
            Spacer()
        }
        .sheet(isPresented: $viewModel.showingCustomInput) {
            CustomWaterInputView(isPresented: $viewModel.showingCustomInput, onAdd: { amount in
                viewModel.waterConsumed += amount
            })
        }
    }
}


#Preview {
    aQuaHomeView().preferredColorScheme(.light)
    //    aQuaHomeV/ew().preferredColorScheme(.dark)
}
