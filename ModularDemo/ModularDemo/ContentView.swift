//
//  ContentView.swift
//  ModularDemo
//
//  Created by jowill on 23/10/25.
//

import SwiftUI
import OnBoardFeature
import LoginFeature

enum AppFlow {
    case onboarding
    case login
    case home
}

struct ContentView: View {
    @State private var flow: AppFlow = .onboarding

    var body: some View {
        switch flow {
        case .onboarding:
            OnBoardView(onFinish: {
                flow = .login
            })

        case .login:
            LoginView(onLoginSuccess: {
                flow = .home
            })

        case .home:
            HomeView(onLogout: {
                flow = .login
            })
        }
    }
}

