//
//  NotesListView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct NotesListView: View {
    @EnvironmentObject var state: AppState
    var notes: [Note]

    var body: some View {
        List {
            ForEach(sortedNotes) { note in
                NavigationLink(destination: NoteDetailView(note: note).environmentObject(state)) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(note.title)
                            .font(.headline)

                        Text(note.body)
                            .lineLimit(2)
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        HStack {
                            if let owner = state.users.first(where: { $0.id == note.ownerId }) {
                                Text(owner.name)
                                    .font(.caption)
                            }
                            Spacer()
                            Text(note.updatedAt, style: .date)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
            .onDelete(perform: delete)
        }
        .listStyle(.plain)
    }

    private var sortedNotes: [Note] {
        notes.sorted(by: { $0.updatedAt > $1.updatedAt })
    }

    private func delete(at offsets: IndexSet) {
        let sorted = sortedNotes
        for idx in offsets {
            let note = sorted[idx]
            if note.ownerId == state.currentUser?.id {
                state.deleteNote(note)
            }
        }
    }
}
