//
//  SideMenuOptions.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import Foundation

enum SideMenuOptions: Int, CaseIterable {
    case home
    case expenses
    case transactionHistory
    case budgetOverview
    case settings
 
    var title: String {
        switch self {
        case .home:
            return "Home"
        case .expenses:
            return "Expenses"
        case .transactionHistory:
            return "Transaction History"
        case .budgetOverview:
            return "Budget Overview"
        case .settings:
            return "Settings"
        }
    }
    var systemImageName: String {
        switch self {
        case .home:
            return "house.fill"
        case .expenses:
            return "pencil.circle.fill"
        case .transactionHistory:
            return "creditcard.circle.fill"
        case .budgetOverview:
            return "briefcase.fill"
        case .settings:
            return "info.circle.fill"
        }
    }
}

extension SideMenuOptions: Identifiable {
    var id: Int {return self.rawValue}
}
