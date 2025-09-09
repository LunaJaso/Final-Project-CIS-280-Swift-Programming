//
//  SideMenuRowView.swift
//  Final Project
//
//  Created by Jason Luna on 10/13/24.
//

import SwiftUI

struct SideMenuRowView: View {
    
    let option: SideMenuOptions
    @Binding var selectedOption: SideMenuOptions?
    
    private var isSelected: Bool {
            selectedOption == option
        }
    
    var body: some View {
        HStack {
            Image(systemName: option.systemImageName)
                .imageScale(.small)
            Text(option.title)
                .font(.subheadline)
                .foregroundStyle(.black)
            Spacer()
        }
        .padding(.leading)
        .frame(width: 216, height: 44)
        .background(isSelected ? .blue.opacity(0.15) : .clear)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    SideMenuRowView(option: .home, selectedOption: .constant(.home))
}
