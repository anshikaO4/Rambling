//
//  Models.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

enum Permission: String, Codable {
case read
case edit
}

struct User: Identifiable, Codable, Equatable {
var id: UUID = UUID()
var name: String
var addressLine1: String?
var addressLine2: String?
var pincode: String?
}

struct SharedPermission: Codable {
var userId: UUID
var permission: Permission
}

struct Note: Identifiable, Codable {
var id: UUID = UUID()
var ownerId: UUID
var title: String
var body: String
var createdAt: Date = Date()
var updatedAt: Date = Date()
var sharedWith: [SharedPermission] = []
}

