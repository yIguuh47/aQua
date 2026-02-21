//
//  HomeViewModel.swift
//  aQua
//
//  Created by Igor Damasceno de Sousa on 21/02/26.
//

import Foundation

final class HomeViewModel: ObservableObject {
    @Published var waterConsumed: Int = 1200
    @Published var dailyGoal: Int = 2000
    @Published var showingCustomInput: Bool = false


       func addWater(_ ml: Int) {
           
       }
    
       func removeWater(_ ml: Int) {
           
       }
}
