//
//  AboutView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import SwiftUI

struct ExpensesView: View {
    @ObservedObject var expenseManager: ExpenseManager
    
    var body: some View {
        VStack() {
            Text("Expenses View")
                .font(.title)
            
            List {
                ForEach(expenseManager.sortedExpenses) { expense in
                    HStack {
                        VStack(alignment: .leading) {
                            Text("\(expense.amount, specifier: "%.2f") - \(expense.description)")
                            Text(expense.date, style: .date)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Button(action: {
                            expenseManager.removeExpense(id: expense.id)
                        }) {
                            Text("-")
                                .font(.headline)
                                .padding()
                                .frame(maxWidth: 50)
                                .background(Color.gray.opacity(0.2))
                                .cornerRadius(8)
                        }
                    }
                    .padding(.vertical, 5)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ExpensesView(expenseManager: ExpenseManager())
}

