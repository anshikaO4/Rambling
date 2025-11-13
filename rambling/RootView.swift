//
//  RootView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct RootView: View {
    @EnvironmentObject var state: AppState

    var body: some View {
        NavigationView {
            Group {
                if state.currentUser != nil {
                    HomeView()
                } else {
                    LoginView()
                }
            }
            .navigationBarHidden(true)
        }
        .environmentObject(state)
    }
}
