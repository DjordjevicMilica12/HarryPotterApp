//
//  Character.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 21. 3. 2026..
//
struct Wand {
    let wood: String
    let core: String
    let length: Double?
}

struct Character: Identifiable {
    let id: String
    let name: String
    let alternateNames: [String]
    let species: Species
    let gender: Gender
    let house: String
    let dateOfBirth: String
    let yearOfBirth: Int?
    let wizard: Bool
    let ancestry: String
    let eyeColour: String
    let hairColour: String
    let wand: Wand?
    let patronus: String
    let hogwartsStudent: Bool
    let hogwartsStaff: Bool
    let actor: String
    let alternateActors: [String]
    let alive: Bool
    let image: String
}
