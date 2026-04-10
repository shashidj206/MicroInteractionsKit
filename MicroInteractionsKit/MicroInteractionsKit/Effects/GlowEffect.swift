//
//  GlowEffect.swift
//  MicroInteractionsKit
//
//  Created by Shashidhar Jagatap on 10/04/26.
//

import SwiftUI

struct GlowEffect: View {
    
    let isActive: Bool
    
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .stroke(
                LinearGradient(
                    colors: [
                        Color.white.opacity(isActive ? 0.8 : 0.3),
                        Color.white.opacity(0.1)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                lineWidth: isActive ? 1.5 : 1
            )
            .blendMode(.overlay)
            .animation(.easeInOut(duration: 0.2), value: isActive)
    }
}
