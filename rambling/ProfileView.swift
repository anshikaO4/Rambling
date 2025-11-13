//
//  ProfileView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var state: AppState
    @Environment(\.presentationMode) var presentation

    var body: some View {
        NavigationView {
            Form {
                if let user = state.currentUser {
                    Section(header: Text("Profile")) {
                        Text(user.name)
                            .font(.headline)

                        if let line1 = user.addressLine1, !line1.isEmpty {
                            Text(line1)
                        }
                        if let line2 = user.addressLine2, !line2.isEmpty {
                            Text(line2)
                        }
                        if let pin = user.pincode, !pin.isEmpty {
                            Text("Pincode: \(pin)")
                        }
                    }
                }

                Section {
                    Button(role: .destructive) {
                        state.logout()
                        presentation.wrappedValue.dismiss()
                    } label: {
                        Text("Logout")
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarItems(trailing:
                Button("Done") {
                    presentation.wrappedValue.dismiss()
                }
            )
        }
    }
}
