//
//  ContentView.swift
//  Directory Playground
//
//  Created by John Evans on 2/17/26.
//

import SwiftUI

struct ContentView: View {
    @State private var searchText = ""
    private let people = PeopleData.loadPeople()

    var filteredPeople: [Person] {
        if searchText.isEmpty {
            return people
        } else {
            return people.filter { person in
                person.name.localizedCaseInsensitiveContains(searchText) ||
                person.role.localizedCaseInsensitiveContains(searchText)
            }
        }
    }

    var groupedPeople: [String: [Person]] {
        Dictionary(grouping: filteredPeople) { person in
            person.lastNameInitial
        }
    }

    var sortedSections: [String] {
        groupedPeople.keys.sorted()
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(sortedSections, id: \.self) { section in
                    Section(header: Text(section)) {
                        ForEach(groupedPeople[section]?.sorted(by: { $0.lastName < $1.lastName }) ?? []) { person in
                            NavigationLink(destination: PersonDetailView(person: person)) {
                                PersonRowView(person: person)
                            }
                        }
                    }
                }
            }
            .navigationTitle("People Directory")
            .searchable(text: $searchText, prompt: "Search by name or role")
        }
    }
}

struct PersonRowView: View {
    let person: Person

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(person.name)
                .font(.headline)
            HStack {
                Text(person.role)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("•")
                    .foregroundColor(.secondary)
                Text(person.level)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}
