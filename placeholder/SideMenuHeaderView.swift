//
//  SideMenuHeaderView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import SwiftUI

class Profile: ObservableObject {
    @Published var username = ""
    @Published var email = ""
}

struct SideMenuHeaderView: View {
    @EnvironmentObject var profile: Profile
 
    var body: some View {
        HStack {
            Image(systemName: "tablecells.badge.ellipsis")
                .symbolRenderingMode(.palette)
                .imageScale(.large)
                .foregroundStyle(Color.blue, Color.green)
                .background(Color.gray.opacity(0.3))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack {
                Text("\(profile.username)")
                    .font(.subheadline)
                Text("\(profile.email)")
                    .font(.footnote)
                    .tint(.green)
            } }
    }
}

#Preview {
    SideMenuHeaderView().environmentObject(Profile())
}
