//
//  TabBarButton.swift
//  nexus_hub
//
//  Created by Lucas Gonzaga Andrade on 17/10/25.
//

import SwiftUI

struct TabBarButton: View {
    let iconName: String
    let label: String
    
    var body: some View {
        Button(action: {}) {
            Image(systemName: iconName)
                .font(.title2)
                .foregroundColor(.gray)
        }
        .accessibilityLabel(label)
    }
}
