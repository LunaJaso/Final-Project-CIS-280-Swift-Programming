//
//  ContentView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import Foundation

import Charts

import SwiftUI

struct BudgetOverviewView: View {
    @ObservedObject var expenseManager: ExpenseManager
    @ObservedObject var revenueManager: RevenueManager
        @State private var showingAddForm = false
        @State private var amount: Double = 0.0
        @State private var description: String = ""
        @State private var category: String = ""
        @State private var date: Date = Date()
    
    private var totalBalance: Double {
           let totalRevenues = revenueManager.revenues.reduce(0) { $0 + $1.amount }
           let totalExpenses = expenseManager.expenses.reduce(0) { $0 + $1.amount }
           return totalRevenues - totalExpenses
       }
   

    var body: some View {
        VStack {
            Text("Budget Overview")
                .font(.title)

            let categoryData = expenseManager.expenses.reduce(into: [String: Double]()) { result, expense in
                result[expense.category, default: 0] += expense.amount
            }

            Chart(categoryData.sorted(by: { $0.key < $1.key }), id: \.key) { category, total in
                SectorMark(
                    angle: .value("Category", total),
                    innerRadius: 50
                )
                .foregroundStyle(by: .value("Category", category))
                .annotation(position: .overlay) {
                    Text("\(category): \(total, specifier: "%.2f")")
                        .font(.caption)
                        .foregroundColor(.black)
                }
            }
            .frame(height: 300)

            HStack {
                Text(totalBalance >= 0 ? "Positive Balance: $\(totalBalance, specifier: "%.2f")" :
                                       "Negative Balance: $\(totalBalance, specifier: "%.2f")")
                                   .font(.headline)
                                   .foregroundColor(totalBalance >= 0 ? .green : .red)
                                   .padding()
            }
            .padding()

        }
        .padding()
        
    }
    
}

#Preview {
    BudgetOverviewView(
        expenseManager: ExpenseManager(),
        revenueManager: RevenueManager()
        )
}
