//
//  PeopleData.swift
//  Directory Playground
//
//  Created by John Evans on 2/17/26.
//

import Foundation

class PeopleData {
    static let csvData = """
Name,Photo,Role,Level,Country,Audience
Emma Johnson,https://example.com/photos/emma.jpg,Software Engineer,Senior,USA,Engineering
Michael Chen,,Product Manager,Lead,Canada,Product
Sarah Williams,https://example.com/photos/sarah.jpg,UX Designer,Mid,UK,Design
James Brown,,Data Scientist,Senior,USA,Data
Olivia Martinez,https://example.com/photos/olivia.jpg,Marketing Manager,Lead,Spain,Marketing
William Davis,,DevOps Engineer,Senior,Germany,Engineering
Sophia Garcia,,HR Manager,Senior,Mexico,People Ops
Benjamin Wilson,https://example.com/photos/ben.jpg,Sales Director,Director,USA,Sales
Isabella Anderson,,Backend Engineer,Mid,USA,Engineering
Lucas Taylor,,Frontend Engineer,Junior,Canada,Engineering
Mia Thomas,https://example.com/photos/mia.jpg,Content Writer,Mid,UK,Marketing
Ethan Moore,,Security Analyst,Senior,USA,Security
Ava Jackson,,Business Analyst,Mid,Australia,Product
Alexander White,,iOS Developer,Senior,USA,Engineering
Charlotte Harris,,Android Developer,Mid,India,Engineering
Daniel Martin,,QA Engineer,Senior,Canada,Engineering
Amelia Thompson,,Operations Manager,Lead,UK,Operations
Matthew Garcia,,Full Stack Engineer,Senior,Spain,Engineering
Emily Rodriguez,,Technical Writer,Mid,USA,Documentation
David Lee,,Systems Architect,Principal,Singapore,Engineering
"""

    static func loadPeople() -> [Person] {
        let lines = csvData.components(separatedBy: .newlines)
        var people: [Person] = []

        // Skip header row and empty lines
        for line in lines.dropFirst() where !line.isEmpty {
            let fields = line.components(separatedBy: ",")

            guard fields.count >= 6 else { continue }

            let person = Person(
                name: fields[0].trimmingCharacters(in: .whitespaces),
                photoURL: fields[1].isEmpty ? nil : fields[1],
                role: fields[2].trimmingCharacters(in: .whitespaces),
                level: fields[3].trimmingCharacters(in: .whitespaces),
                country: fields[4].trimmingCharacters(in: .whitespaces),
                audience: fields[5].trimmingCharacters(in: .whitespaces)
            )

            people.append(person)
        }

        return people
    }
}
