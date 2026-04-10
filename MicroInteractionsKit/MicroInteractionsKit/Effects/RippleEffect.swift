//
//  RippleEffect.swift
//  MicroInteractionsKit
//
//  Created by Shashidhar Jagatap on 10/04/26.
//

import SwiftUI

struct RippleEffect: View {
    
    @State private var animate = false
    
    var body: some View {
        Circle()
            .fill(Color.white.opacity(0.25))
            .frame(width: 120, height: 120) // fixed size (no layout shift)
            .scaleEffect(animate ? 2.5 : 0.2)
            .opacity(animate ? 0 : 1)
            .onAppear {
                withAnimation(.easeOut(duration: 0.6)) {
                    animate = true
                }
            }
    }
}
