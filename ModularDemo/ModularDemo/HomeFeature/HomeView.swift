//
//  HomeView.swift
//  ModularDemo
//
//  Created by jowill on 24/10/25.
//

import Foundation
import SwiftUI

struct HomeView: View {
    var onLogout: () -> Void

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                Text("🏠 Welcome to Home!")
                    .font(.largeTitle)
                    .bold()

                Text("This view lives **outside** any Swift Package.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                Button("Logout") {
                    onLogout()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
