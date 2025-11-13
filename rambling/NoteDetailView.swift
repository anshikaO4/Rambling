//
//  NoteDetailView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct NoteDetailView: View {
    @EnvironmentObject var state: AppState
    @State var note: Note
    @State private var showingEdit = false
    @State private var showingShare = false
    @State private var activeSheet: ActiveSheet?

    enum ActiveSheet: Identifiable {
        case edit, share
        var id: Int { hashValue }
    }

    init(note: Note) {
        _note = State(initialValue: note)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(note.title)
                .font(.title)
                .bold()

            Text(note.body)
                .font(.body)
                .padding(.top, 4)

            Spacer()

            HStack {
                if canEdit() {
                    Button("Edit") { activeSheet = .edit }
                        .buttonStyle(.bordered)
                }

                Button("Share") { activeSheet = .share }
                    .buttonStyle(.bordered)
            }
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
        .onReceive(state.$notes) { notes in
            if let updated = notes.first(where: { $0.id == note.id }) {
                note = updated
            }
        }
        .sheet(item: $activeSheet) { item in
            switch item {
            case .edit:
                NoteEditView(existingNote: note) { _ in
                    activeSheet = nil
                }
                .environmentObject(state)
            case .share:
                ShareView(note: note)
            }
        }
    }

    func canEdit() -> Bool {
        guard let me = state.currentUser?.id else { return false }
        return state.permission(for: note, userId: me) == .edit
    }
}

