//
//  ContentView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import SwiftUI

struct MainView: View {
    @StateObject private var profile = Profile()
    @State private var showMenu = false
    @State private var selectedTab: SideMenuOptions = .home
    @State private var viewTitle = "Home"
    
    @StateObject var expenseManager = ExpenseManager()
    @StateObject var revenueManager = RevenueManager()
    
    var body: some View {
        VStack {
            NavigationStack {
                ZStack {
                    TabView(selection: $selectedTab) {
                        HomeView(expenseManager: expenseManager).tag(SideMenuOptions.home)
                        ExpensesView(expenseManager: expenseManager).tag(SideMenuOptions.expenses)
                        TransactionHistoryView(expenseManager: expenseManager, revenueManager: revenueManager).tag(SideMenuOptions.transactionHistory)
                        BudgetOverviewView(expenseManager: expenseManager, revenueManager: revenueManager).tag(SideMenuOptions.budgetOverview)
                        
                        SettingsView().environmentObject(profile).tag(SideMenuOptions.settings)
                    }
                    
                  
                    SideMenuView(
                        isShowing: $showMenu,
                        selectedTab: $selectedTab
                    ).environmentObject(profile)
                }
                .toolbar(showMenu ? .hidden : .visible, for: .navigationBar)
                .navigationTitle(selectedTab.title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar { ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        showMenu.toggle()
                    }, label: {
                        Image(systemName: "line.3.horizontal")
                    })
                }}
            }
        }
        .padding()
    }
}

#Preview {
    MainView().environmentObject(Profile())
}
