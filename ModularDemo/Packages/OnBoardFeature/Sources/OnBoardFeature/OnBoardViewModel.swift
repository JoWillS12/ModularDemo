//
//  File.swift
//  OnBoardFeature
//
//  Created by jowill on 23/10/25.
//

import Foundation
import SwiftUI
import Combine

@available(macOS 10.15, *)
@MainActor
public final class OnBoardViewModel: ObservableObject {
    @Published public var hasSeenOnboarding = false

    public init() {}
}
