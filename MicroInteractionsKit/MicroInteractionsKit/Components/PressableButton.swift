//
//  PressableButton.swift
//  MicroInteractionsKit
//
//  Created by Shashidhar Jagatap on 10/04/26.
//

import SwiftUI

public struct PressableButton: View {
    
    private let title: String
    private let action: () -> Void
    
    @GestureState private var isPressed = false
    @State private var showRipple = false
    @State private var isDeepPress = false
    
    public init(title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    public var body: some View {
        ZStack {
            
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .frame(minWidth: 140)
                .background(.ultraThinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    GlowEffect(isActive: isPressed || isDeepPress)
                )
                .scaleEffect(isDeepPress ? 0.92 : (isPressed ? 0.94 : 1.0))
                .offset(y: isPressed ? 2 : 0)
                .shadow(
                    color: .black.opacity(isPressed ? 0.15 : 0.3),
                    radius: isPressed ? 4 : 10,
                    x: 0,
                    y: isPressed ? 2 : 6
                )
        }
        .overlay {
            if showRipple {
                RippleEffect()
                    .allowsHitTesting(false)
            }
        }
        .animation(
            .spring(response: 0.22, dampingFraction: 0.45),
            value: isPressed
        )
        .animation(nil, value: showRipple) // prevent layout jump
        .gesture(combinedGesture)
    }
}

// MARK: - Gesture Handling
private extension PressableButton {
    
    var combinedGesture: some Gesture {
        
        let pressGesture = LongPressGesture(minimumDuration: 0)
            .updating($isPressed) { value, state, _ in
                state = value
            }
        
        let deepPressGesture = LongPressGesture(minimumDuration: 0.35)
            .onEnded { _ in
                isDeepPress = true
                triggerHaptic()
            }
        
        return pressGesture
            .simultaneously(with: deepPressGesture)
            .onEnded { _ in
                handleRelease()
            }
    }
    
    func handleRelease() {
        if isDeepPress {
            isDeepPress = false
        } else {
            action()
            triggerRipple()
        }
    }
}

// MARK: - Effects
private extension PressableButton {
    
    func triggerRipple() {
        showRipple = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            showRipple = false
        }
    }
    
    func triggerHaptic() {
        #if os(iOS)
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        #endif
    }
}

#Preview {
    ZStack {
        LinearGradient(
            colors: [
                .red.opacity(0.6),
                .brown,
                .blue,
                .black.opacity(0.6),
                .red.opacity(0.6),
                .blue
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
        PressableButton(title: "Tap Me") {
            print("Tapped")
        }
    }
}
