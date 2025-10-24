// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI

@available(macOS 11.0, *)
public struct OnBoardView: View {
    public var onFinish: () -> Void

    public init(onFinish: @escaping () -> Void) {
        self.onFinish = onFinish
    }

    public var body: some View {
        VStack(spacing: 20) {
            Text("👋 Welcome to ModularDemo")
                .font(.largeTitle)
                .bold()

            Text("This is the onboarding screen from OnBoardFeature module.")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button("Continue to Login") {
                onFinish()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
