//
//  ShareView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct ShareView: View {
    @EnvironmentObject var state: AppState
    @Environment(\.presentationMode) var presentation
    @State var note: Note

    var body: some View {
        NavigationView {
            Form {
                // MARK: - Share Options
                Section(header: Text("Share \(note.title)")) {
                    ForEach(state.users.filter { $0.id != note.ownerId }) { user in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(user.name)
                                if let pin = user.pincode {
                                    Text(pin)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                            Spacer()

                            let current = note.sharedWith.first(where: { $0.userId == user.id })?.permission

                            Menu {
                                Button("No access") { setPermission(for: user, permission: nil) }
                                Button("Read") { setPermission(for: user, permission: .read) }
                                Button("Edit") { setPermission(for: user, permission: .edit) }
                            } label: {
                                Text(current?.rawValue.capitalized ?? "No access")
                                    .foregroundColor(.blue)
                                    .padding(6)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 6)
                                            .stroke(Color.blue, lineWidth: 1)
                                    )
                            }
                        }
                    }
                }

                // MARK: - Current Shares
                Section(header: Text("Current shares")) {
                    ForEach(note.sharedWith, id: \.userId) { sp in
                        if let u = state.users.first(where: { $0.id == sp.userId }) {
                            HStack {
                                Text(u.name)
                                Spacer()
                                Text(sp.permission.rawValue.capitalized)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationBarTitle("Share", displayMode: .inline)
            .navigationBarItems(trailing: Button("Done") {
                presentation.wrappedValue.dismiss()
            })
        }
        .onReceive(state.$notes) { notes in
            if let updated = notes.first(where: { $0.id == note.id }) {
                note = updated
            }
        }
    }

    // MARK: - Permission Setter
    func setPermission(for user: User, permission: Permission?) {
        state.setPermission(noteId: note.id, for: user.id, permission: permission)
    }
}
