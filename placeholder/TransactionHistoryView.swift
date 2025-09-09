// PortfolioView.swift
// Final Project
//
// Created by Jason Luna on 10/13/24.

// PortfolioView.swift
// Final Project
//
// Created by Jason Luna on 10/13/24.

import SwiftUI

struct TransactionHistoryView: View {
    @ObservedObject var expenseManager: ExpenseManager
    @ObservedObject var revenueManager: RevenueManager
    @State private var showingAddForm = false
    @State private var amount: Double = 0.0
    @State private var description: String = ""
    @State private var category: String = ""
    @State private var date: Date = Date()
    @State private var isExpense: Bool = true
    var body: some View {
        VStack {
            Text("Transaction History")
                .font(.title)
            
            List {
                Text("Expenses")
                    .font(.title)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                ForEach(expenseManager.sortedExpenses) { expense in
                    HStack {
                        VStack(alignment: .leading) {
                            Text("-\(expense.amount, specifier: "%.2f") - \(expense.description)")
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
                }
                
                Divider()
                    .padding(.vertical)
                    .background(Color.gray)
                    .opacity(0.2)
                    .cornerRadius(8)
                
                Text("Revenues")
                    .font(.title)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                ForEach(revenueManager.sortedRevenues) { revenue in
                    HStack {
                        VStack(alignment: .leading) {
                            Text("+\(revenue.amount, specifier: "%.2f") - \(revenue.description)")
                            Text(revenue.date, style: .date)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Button(action: {
                            revenueManager.removeRevenue(id: revenue.id)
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
            
            Button(action: {
                showingAddForm.toggle()
            }) {
                Text("+")
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: 50)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(8)
            }
            .sheet(isPresented: $showingAddForm) {
                AddTransactionForm(
                    amount: $amount,
                    description: $description,
                    category: $category,
                    date: $date,
                    isExpense: $isExpense,
                    expenseManager: expenseManager,
                    revenueManager: revenueManager
                )
            }
        }
    }
}

#Preview {
    TransactionHistoryView(expenseManager: ExpenseManager(), revenueManager: RevenueManager())
}
