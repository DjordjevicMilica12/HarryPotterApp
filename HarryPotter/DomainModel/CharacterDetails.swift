//
//  CharacterDetails.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import Foundation

struct CharacterDetails: Identifiable{
    let id: String
    let name: String
    let imageURL: String?
    let status: String
    let species: String
    let gender: String
    
    let house: String?
    let dateOfBirth: String?
    let patronus: String?
    let actor: String?
    let ancestry: String?
}
