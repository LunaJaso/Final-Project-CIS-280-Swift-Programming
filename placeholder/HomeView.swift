//
//  HomeView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import Foundation

import Charts

import SwiftUI
struct HomeView: View {
    @ObservedObject var expenseManager: ExpenseManager
    
    var body: some View {
        VStack {
            Text("Summary")
                .font(.title)
                .padding(.top)
            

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

        }
        .padding()
    }
}

#Preview {
    HomeView(expenseManager: ExpenseManager())
}
