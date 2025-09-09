//
//  RevenueClass.swift
//  Final Project
//
//  Created by Jason Luna on 11/11/24.
//

import Foundation

struct Revenue: Identifiable {
    var id = UUID()
    var amount: Double
    var description: String
    var category: String
    var date: Date
}
