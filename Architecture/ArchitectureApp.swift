//
//  ArchitectureApp.swift
//  Architecture
//
//  Created by user on 09.12.2025.
//

import SwiftUI

@main
struct ArchitectureApp: App {

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                TestFeatureScreen(presenter: TestFeaturePresenter()) { routing in
                    switch routing {
                    case .feature2:
                        Text("Feature 2")
                    }
                }
            }
        }
    }
}
