//
//  ramblingApp.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import SwiftUI

@main
struct ramblingApp: App {
    //singleton instance
    @StateObject private var state = AppState.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(state)
        }
    }
}
