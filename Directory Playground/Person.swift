//
//  Person.swift
//  Directory Playground
//
//  Created by John Evans on 2/17/26.
//

import Foundation

struct Person: Identifiable {
    let id = UUID()
    let name: String
    let photoURL: String?
    let role: String
    let level: String
    let country: String
    let audience: String

    var firstName: String {
        name.components(separatedBy: " ").first ?? ""
    }

    var lastName: String {
        let components = name.components(separatedBy: " ")
        return components.count > 1 ? components.last ?? "" : ""
    }

    var lastNameInitial: String {
        String(lastName.prefix(1)).uppercased()
    }
}
