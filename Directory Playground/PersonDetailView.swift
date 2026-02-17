//
//  PersonDetailView.swift
//  Directory Playground
//
//  Created by John Evans on 2/17/26.
//

import SwiftUI

struct PersonDetailView: View {
    let person: Person

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header Section
                VStack(spacing: 16) {
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.blue)

                    Text(person.name)
                        .font(.largeTitle)
                        .bold()
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 20)

                Divider()

                // Details Section
                VStack(alignment: .leading, spacing: 16) {
                    DetailRow(label: "Role", value: person.role)
                    DetailRow(label: "Level", value: person.level)
                    DetailRow(label: "Country", value: person.country)
                    DetailRow(label: "Team", value: person.audience)
                }
                .padding(.horizontal)

                Spacer()
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetailRow: View {
    let label: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(value)
                .font(.body)
        }
    }
}

#Preview {
    NavigationStack {
        PersonDetailView(person: Person(
            name: "Emma Johnson",
            photoURL: nil,
            role: "Software Engineer",
            level: "Senior",
            country: "USA",
            audience: "Engineering"
        ))
    }
}
