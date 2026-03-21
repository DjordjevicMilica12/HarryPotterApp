//
//  Enums.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 21. 3. 2026..
//

import Foundation

enum Gender: String, Codable {
    case male
    case female
    case unknown
    
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let value = (try? container.decode(String.self))?.lowercased()
        self = Gender(rawValue: value ?? "") ?? .unknown
    }
}

enum Species: String, Codable {
    case human
    case halfGiant
    case ghost
    case unknown
    
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let value = (try? container.decode(String.self))?.lowercased()
        self = Species(rawValue: value ?? "") ?? .unknown
    }
}
