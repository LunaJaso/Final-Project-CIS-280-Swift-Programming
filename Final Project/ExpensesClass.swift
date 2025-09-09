//
//  ExpensesClass.swift
//  Final Project
//
//  Created by Jason Luna on 11/6/24.
//

import Foundation

struct Expense: Identifiable {
    var id = UUID()
    var amount: Double
    var description: String
    var category: String
    var date: Date
}
