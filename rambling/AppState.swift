//
//  AppState.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
@MainActor
final class AppState: ObservableObject {
    static let shared = AppState()
    
    @Published var users: [User] = []
    @Published var notes: [Note] = []
    @Published var currentUser: User?
    
    private init() {
        users = LocalStorage.shared.loadUsers()
        notes = LocalStorage.shared.loadNotes()
        if let id = LocalStorage.shared.loadCurrentUser() {
            currentUser = users.first(where: { $0.id == id })
        } else {
            currentUser = nil
        }
    }
    
    // MARK: - Save Methods
    func saveUsers() {
        LocalStorage.shared.saveUsers(users)
    }
    
    func saveNotes() {
        LocalStorage.shared.saveNotes(notes)
    }
    
    // MARK: - User Actions
    func createUser(name: String, address1: String?, address2: String?, pincode: String?) -> User {
        let u = User(name: name, addressLine1: address1, addressLine2: address2, pincode: pincode)
        users.append(u)
        saveUsers()
        return u
    }
    
    func updateUser(_ user: User) {
        guard let idx = users.firstIndex(where: { $0.id == user.id }) else { return }
        users[idx] = user
        saveUsers()
        if currentUser?.id == user.id { currentUser = user }
    }
    
    func login(user: User) {
        currentUser = user
        LocalStorage.shared.saveCurrentUser(user.id)
    }
    
    func logout() {
        currentUser = nil
        LocalStorage.shared.saveCurrentUser(nil)
    }
    
    // MARK: - Notes Actions
    func createNote(title: String, body: String) -> Note? {
        guard let ownerId = currentUser?.id else { return nil }
        var n = Note(ownerId: ownerId, title: title, body: body)
        notes.append(n)
        saveNotes()
        return n
    }
    
    func updateNote(_ note: Note) {
        guard let idx = notes.firstIndex(where: { $0.id == note.id }) else { return }
        var n = note
        n.updatedAt = Date()
        notes[idx] = n
        saveNotes()
    }
    
    func deleteNote(_ note: Note) {
        notes.removeAll(where: { $0.id == note.id })
        saveNotes()
    }
    
    // MARK: - Sharing
    func setPermission(noteId: UUID, for userId: UUID, permission: Permission?) {
        guard let idx = notes.firstIndex(where: { $0.id == noteId }) else { return }
        var note = notes[idx]
        note.sharedWith.removeAll(where: { $0.userId == userId })
        if let p = permission {
            note.sharedWith.append(SharedPermission(userId: userId, permission: p))
        }
        notes[idx] = note
        saveNotes()
    }
    
    func permission(for note: Note, userId: UUID) -> Permission? {
        if note.ownerId == userId { return .edit }
        return note.sharedWith.first(where: { $0.userId == userId })?.permission
    }
}
