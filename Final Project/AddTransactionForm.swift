//
//  AddTransactionForm.swift
//  Final Project
//
//  Created by Jason Luna on 11/11/24.
//

import Foundation

import SwiftUI

struct AddTransactionForm: View {
    @Binding var amount: Double
    @Binding var description: String
    @Binding var category: String
    @Binding var date: Date
    @Binding var isExpense: Bool
    
    @ObservedObject var expenseManager: ExpenseManager
    @ObservedObject var revenueManager: RevenueManager
    
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Transaction Details")) {
                    TextField("Description", text: $description)
                    TextField("Category", text: $category)
                    TextField("Amount", value: $amount, formatter: NumberFormatter())
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    
                    Toggle("Is this an expense?", isOn: $isExpense)
                }
                
                Section {
                    Button("Add Transaction") {
                        if isExpense {
                            expenseManager.addExpense(amount: amount, description: description, category: category, date: date)
                        } else {
                            revenueManager.addRevenue(amount: amount, description: description, category: category, date: date)
                        }
                        amount = 0.0
                        description = ""
                        category = ""
                        date = Date()
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
            .navigationTitle("Add Transaction")
        }
    }
}

struct AddTransactionForm_Previews: PreviewProvider {
    static var previews: some View {
        AddTransactionForm(
            amount: .constant(50.0),
            description: .constant("Groceries"),
            category: .constant("Food"),
            date: .constant(Date()),
            isExpense: .constant(true),
            expenseManager: ExpenseManager(),
            revenueManager: RevenueManager()
        )
        .previewDevice("iPhone 15 Pro")
    }
}
