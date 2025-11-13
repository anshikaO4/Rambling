//
//  AccountSetupView.swift
//  rambling
//
//  Created by Anshika on 13/11/25.
//

import Foundation
import SwiftUI

struct AccountSetupView: View {
    @Environment(\.presentationMode) var presentation
    @State private var name = ""
    @State private var pincode = ""
    @State private var address1 = ""
    @State private var address2 = ""
    @State private var loading = false
    @State private var errorMsg: String?

    let onComplete: (User) -> Void
    let pincodeService = PincodeService()

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Your Name")) {
                    TextField("Full name", text: $name)
                }

                Section(header: Text("Pincode (Postal Code)")) {
                    HStack {
                        TextField("Pincode", text: $pincode)
                            .keyboardType(.numberPad)
                        Button("Lookup") { lookupPincode() }
                    }

                    if loading { Text("Looking up...").foregroundColor(.gray) }
                    if let err = errorMsg { Text(err).foregroundColor(.red) }
                }

                Section(header: Text("Address")) {
                    TextField("Address Line 1", text: $address1)
                    TextField("Address Line 2", text: $address2)
                }
            }
            .navigationTitle("Setup Account")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { presentation.wrappedValue.dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        let u = User(
                            name: name,
                            addressLine1: address1.isEmpty ? nil : address1,
                            addressLine2: address2.isEmpty ? nil : address2,
                            pincode: pincode.isEmpty ? nil : pincode
                        )
                        onComplete(u)
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }

    // MARK: - Pincode Lookup
    func lookupPincode() {
        errorMsg = nil
        loading = true

        pincodeService.fetchAddress(for: pincode) { result in
            DispatchQueue.main.async {
                loading = false
                switch result {
                case .success(let offices):
                    if let first = offices.first {
                        self.address1 = [first.Name, first.District].compactMap { $0 }.joined(separator: ", ")
                        self.address2 = first.State ?? ""
                    } else {
                        self.errorMsg = "No post office found for this pincode"
                    }
                case .failure(let error):
                    self.errorMsg = "Lookup failed: \(error.localizedDescription)"
                }
            }
        }
    }
}
