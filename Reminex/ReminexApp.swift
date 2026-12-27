//
//  ReminexApp.swift
//  Reminex
//
//  Created by Dhanush Arun on 3/29/25.
//

import SwiftUI

@main
struct ReminexApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                WelcomeView()
            }
            .navigationViewStyle(StackNavigationViewStyle()) // Makes iPad behave like iPhone
        }
    }
}
