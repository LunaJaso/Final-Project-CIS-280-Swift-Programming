//
//  ExpenseManager.swift
//  Final Project
//
//  Created by Jason Luna on 11/6/24.
//

import SwiftUI

class ExpenseManager: ObservableObject {
    @Published var expenses: [Expense] = []
    
    var sortedExpenses: [Expense] {
            expenses.sorted(by: { $1.date < $0.date })
        }
    
    init() {
        if expenses.isEmpty {
                    addExampleExpenses()
                }
        }
        
        private func addExampleExpenses() {
            let formatter = DateFormatter()
                    formatter.dateFormat = "MM-dd-yyyy"
            
            let exampleExpenses = [
                Expense(amount: 25.50, description: "Grocery Store", category: "Food", date: formatter.date(from: "01-10-2024")!),
                           Expense(amount: 45.75, description: "Electricity Bill", category: "Utilities", date: formatter.date(from: "01-05-2024")!),
                           Expense(amount: 60.00, description: "Dinner with Friends", category: "Food", date: formatter.date(from: "01-15-2024")!),
                           Expense(amount: 120.00, description: "Movie Tickets", category: "Entertainment", date: formatter.date(from: "01-20-2024")!),
                           Expense(amount: 150.00, description: "New Shoes", category: "Shopping", date: formatter.date(from: "01-25-2024")!)
            ]
            
            expenses.append(contentsOf: exampleExpenses)
        }
    
    func addExpense(amount: Double, description: String, category: String, date: Date) {
        let newExpense = Expense(amount: amount, description: description, category: category, date: date)
        expenses.append(newExpense)
        
        expenses.sort { $1.date < $0.date }
    }

    func removeExpense(id: UUID) {
        expenses.removeAll { $0.id == id }
    }
}

