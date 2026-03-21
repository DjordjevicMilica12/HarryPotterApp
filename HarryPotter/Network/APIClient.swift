//
//  APIClient.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 14. 3. 2026..
//

import Foundation

class APIClient{
    
    func fetch<T: Decodable>(_ endopoint: Endpoint) async throws -> T {
        let (data, _) = try await URLSession.shared.data(from: endopoint.url)
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        return try JSONDecoder().decode(T.self, from: data)
    }
    
}
