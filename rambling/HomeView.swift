//
//  HomeView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct HomeView: View {
    @EnvironmentObject var state: AppState
    @State private var showingProfile = false
    @State private var showingNewNote = false
    @State private var selection = 0
    
    var body: some View {
        NavigationView {
            VStack {
                // Top bar
                HStack {
                    Text("🧠 RAMbling")
                        .font(.title2)
                        .bold()
                    
                    Spacer()
                    
                    Button(action: { showingProfile = true }) {
                        if let name = state.currentUser?.name {
                            Text(String(name.prefix(1)))
                                .font(.headline)
                                .frame(width: 36, height: 36)
                                .background(Circle().strokeBorder(lineWidth: 2))
                                .cornerRadius(18)
                        } else {
                            Image(systemName: "person.crop.circle")
                                .resizable()
                                .frame(width: 32, height: 32)
                        }
                    }
                    .sheet(isPresented: $showingProfile) {
                        ProfileView()
                            .environmentObject(state)
                    }
                }
                .padding([.horizontal, .top])
                
                // Segment control
                Picker("", selection: $selection) {
                    Text("My Notes").tag(0)
                    Text("Shared Notes").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding([.leading, .trailing])
                
                // Notes list
                Group {
                    if selection == 0 {
                        NotesListView(
                            notes: state.notes.filter { $0.ownerId == state.currentUser?.id }
                        )
                    } else {
                        NotesListView(
                            notes: state.notes.filter { note in
                                guard let me = state.currentUser?.id else { return false }
                                return note.ownerId != me &&
                                note.sharedWith.contains(where: { $0.userId == me })
                            }
                        )
                    }
                }
                .padding(.top)
                
                Spacer()
                
                // Add note button
                HStack {
                    Spacer()
                    Button(action: { showingNewNote = true }) {
                        Image(systemName: "plus.circle.fill")
                            .resizable()
                            .frame(width: 56, height: 56)
                            .foregroundColor(.accentColor)
                            .padding()
                    }
                    .sheet(isPresented: $showingNewNote) {
                        NoteEditView(existingNote: nil) { _ in
                            showingNewNote = false
                        }
                        .environmentObject(state)
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }
}
