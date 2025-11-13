//
//  LoginView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct LoginView: View {
    @EnvironmentObject var state: AppState
    @State private var showingCreate = false

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Welcome to RAMbling")
                    .font(.largeTitle)
                    .bold()

                if state.users.isEmpty {
                    Text("No users found. Create an account to get started.")
                        .foregroundColor(.secondary)
                }

                // List of users
                List {
                    ForEach(state.users) { user in
                        Button(action: {
                            state.login(user: user)
                        }) {
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(user.name)
                                        .bold()
                                    if let pin = user.pincode {
                                        Text(pin)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }

                // Create account button
                Button(action: { showingCreate = true }) {
                    Text("Create Account")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 8).stroke())
                }
                .sheet(isPresented: $showingCreate) {
                    AccountSetupView { newUser in
                        state.users.append(newUser)
                        state.saveUsers()
                        state.login(user: newUser)
                        showingCreate = false
                    }
                }

                Spacer()
            }
            .padding()
            .navigationBarHidden(true)
        }
    }
}

