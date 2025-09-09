//
//  SideMenuView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import SwiftUI

struct SideMenuView: View {
    
    @Binding var isShowing: Bool
    @Binding var selectedTab: SideMenuOptions
    @State private var selectedOption: SideMenuOptions?
    @EnvironmentObject var profile: Profile
    
    private func onOptionTapped(_ option: SideMenuOptions) {
        selectedOption = option
        selectedTab = option
        isShowing = false
    }
    
    var body: some View {
        ZStack { if isShowing {
            Rectangle()
                .opacity(0.3)
                .ignoresSafeArea()
                .onTapGesture {
                    isShowing.toggle()
                }
            HStack {
                VStack(alignment: .leading, spacing: 32) {
                    SideMenuHeaderView().environmentObject(profile)

                    VStack {
                        ForEach(SideMenuOptions.allCases) {
                            option in
                            Button(action: {
                                onOptionTapped(option)
                            }, label: { SideMenuRowView(option:option, selectedOption: $selectedOption)
                            })
                        }
                    }
                    Spacer()
                }
                .padding()
                .frame(width:270, alignment: .leading)
                    .background(.white)
                Spacer()
            }
            }
        }
        //.background(.psPrimary)
    }
}

#Preview {
    SideMenuView(isShowing: .constant(true), selectedTab: .constant(SideMenuOptions.home))
}
