//
//  Endpoints.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 14. 3. 2026..
//

import Foundation

enum Endpoint{
    case characterList
    case characterDetails(name: String)
    
    var url: URL{
        switch self{
        case .characterList:
            return URL(string: "https://hp-api.onrender.com/api/characters")!
        case .characterDetails(let name):
            let encoded = name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? name
            return URL(string: "https://hp-api.onrender.com/api/characters/\(encoded)")!
        }
        
    }
}
