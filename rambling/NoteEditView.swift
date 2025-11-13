//
//  NoteEditView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct NoteEditView: View {
    @EnvironmentObject var state: AppState
    @Environment(\.presentationMode) var presentation
    @State var title: String = ""
    @State var bodyText: String = ""
    var existingNote: Note?
    var onComplete: (Note) -> Void

    init(existingNote: Note?, onComplete: @escaping (Note) -> Void) {
        self.existingNote = existingNote
        self.onComplete = onComplete
        _title = State(initialValue: existingNote?.title ?? "")
        _bodyText = State(initialValue: existingNote?.body ?? "")
    }

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Title")) {
                    TextField("Title", text: $title)
                }

                Section(header: Text("Body")) {
                    TextEditor(text: $bodyText)
                        .frame(minHeight: 200)
                }
            }
            .navigationBarTitle(existingNote == nil ? "New Note" : "Edit Note", displayMode: .inline)
            .navigationBarItems(
                leading: Button("Cancel") { presentation.wrappedValue.dismiss() },
                trailing: Button("Save") {
                    save()
                }
                .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            )
        }
    }

    func save() {
        if var n = existingNote {
            n.title = title
            n.body = bodyText
            n.updatedAt = Date()
            state.updateNote(n)
            onComplete(n)
            presentation.wrappedValue.dismiss()
        } else if let new = state.createNote(title: title, body: bodyText) {
            onComplete(new)
            presentation.wrappedValue.dismiss()
        }
    }
}
