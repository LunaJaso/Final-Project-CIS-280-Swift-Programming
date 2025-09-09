//
//  PortfolioView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import Foundation

import SwiftUI

import SwiftUI
import UserNotifications

struct SettingsView: View {
    @EnvironmentObject var profile: Profile
    @State private var notifications = false
    @State private var date = Date()
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Settings")
                .font(.title)
            HStack { Toggle("Notifications (WIP)", isOn: $notifications)
                
            }
            HStack {
                
                if notifications == true {
                    DatePicker(
                           "Daily Notifcations",
                           selection: $date,
                           displayedComponents: [.hourAndMinute]
                           
                           
                       )
                }
            }
            HStack {
                TextField(
                        "User name",
                        text: $profile.username
                    )
            
            }
            HStack {
                TextField(
                        "Email Address",
                        text: $profile.email
                    )
            
            }

     
            
        }
        .padding(.bottom, 50.0)
        .frame(width: 300.0)
        
    }
}

#Preview {
    SettingsView().environmentObject(Profile())
}
