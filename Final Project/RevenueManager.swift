//
//  RevenueManager.swift
//  Final Project
//
//  Created by Jason Luna on 11/11/24.
//

import SwiftUI

class RevenueManager: ObservableObject {
    @Published var revenues: [Revenue] = []
    
    var sortedRevenues: [Revenue] {
        revenues.sorted(by: { $1.date < $0.date })
    }
    
    init() {
        if revenues.isEmpty {
                    addExampleRevenue()
                }
        }
        
        private func addExampleRevenue() {
            let formatter = DateFormatter()
                    formatter.dateFormat = "MM-dd-yyyy"
            
            let exampleRevenue = [
                Revenue(amount: 25.50, description: "Payback from John", category: "Friend", date: formatter.date(from: "01-10-2024")!),
                           Revenue(amount: 5.75, description: "Electricity Bill Payback", category: "Overcharge", date: formatter.date(from: "01-05-2024")!),
                           Revenue(amount: 60.00, description: "Dinner with Friends Fund", category: "Friend", date: formatter.date(from: "01-15-2024")!),
                           Revenue(amount: 120.00, description: "Paycheck 1", category: "Work", date: formatter.date(from: "01-20-2024")!),
                           Revenue(amount: 150.00, description: "Paycheck 2", category: "Work", date: formatter.date(from: "01-25-2024")!)
            ]
            
            revenues.append(contentsOf: exampleRevenue)
        }
    
    func addRevenue(amount: Double, description: String, category: String, date: Date) {
        let newRevenue = Revenue(amount: amount, description: description, category: category, date: date)
        revenues.append(newRevenue)
        
        revenues.sort { $1.date < $0.date }
    }

    func removeRevenue(id: UUID) {
        revenues.removeAll { $0.id == id }
    }
}
