//
//  ContentView.swift
//  MicroInteractionsKit
//
//  Created by Shashidhar Jagatap on 10/04/26.
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    .red.opacity(0.6),
                    .brown,
                    .blue,
                    .black.opacity(0.6),
                    .red.opacity(0.6)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 32) {
                
                Text("Apple-Level Micro Interactions")
                    .font(.title.bold())
                    .foregroundStyle(.white)
                    .padding()
                
                PressableButton(title: "Tap Me") {
                    print("Tapped")
                }
                
                PressableButton(title: "Continue") {
                    print("Continue tapped")
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            Spacer()
        }
    }
}

#Preview {
    ContentView()
}
