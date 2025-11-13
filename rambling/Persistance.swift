//
//  Persistance.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

class LocalStorage {
    static let shared = LocalStorage()
    private init() {}
    
    let usersFile = "users.json"
    let notesFile = "notes.json"
    let currentUserFile = "current_user_id.txt"
    
    private func url(for filename: String) -> URL {
        let fm = FileManager.default
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return docs.appendingPathComponent(filename)
    }
    
    // MARK: - Users
    func saveUsers(_ users: [User]) {
        let url = self.url(for: usersFile)
        do {
            let data = try JSONEncoder().encode(users)
            try data.write(to: url, options: .atomic)
        } catch {
            print("Error saving users:", error)
        }
    }
    
    func loadUsers() -> [User] {
        let url = self.url(for: usersFile)
        do {
            let data = try Data(contentsOf: url)
            let users = try JSONDecoder().decode([User].self, from: data)
            return users
        } catch {
            return []
        }
    }
    
    // MARK: - Notes
    func saveNotes(_ notes: [Note]) {
        let url = self.url(for: notesFile)
        do {
            let data = try JSONEncoder().encode(notes)
            try data.write(to: url, options: .atomic)
        } catch {
            print("Error saving notes:", error)
        }
    }
    
    func loadNotes() -> [Note] {
        let url = self.url(for: notesFile)
        do {
            let data = try Data(contentsOf: url)
            let notes = try JSONDecoder().decode([Note].self, from: data)
            return notes
        } catch {
            return []
        }
    }
    
    // MARK: - Current User
    func saveCurrentUser(_ id: UUID?) {
        let url = self.url(for: currentUserFile)
        do {
            if let id = id {
                try id.uuidString.write(to: url, atomically: true, encoding: .utf8)
            } else {
                // remove current user file on logout
                if FileManager.default.fileExists(atPath: url.path) {
                    try FileManager.default.removeItem(at: url)
                }
            }
        } catch {
            print("Error saving current user id:", error)
        }
    }
    
    func loadCurrentUser() -> UUID? {
        let url = self.url(for: currentUserFile)
        do {
            let idString = try String(contentsOf: url, encoding: .utf8)
            return UUID(uuidString: idString.trimmingCharacters(in: .whitespacesAndNewlines))
        } catch {
            return nil
        }
    }
}
