//
//  CharacterRepository.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import Foundation


class CharacterRepository{
    let apiClient = APIClient()
    
    func getCharacterList() async throws -> [Character]{
        let dtos: [CharacterDTO] = try await apiClient.fetch(.characterList)
        return dtos.map{ $0.toDomain()}
    }
    
    
    func getCharacterDetails(name:String) async throws -> Character{
        do{
            let dtos: [CharacterDTO] = try await apiClient.fetch(.characterDetails(name: name))
            
            if let dto = dtos.first{
                return dto.toDomain()
            }
        }catch{}
        
        let dtos: [CharacterDTO] = try await apiClient.fetch(.characterList)
        
        guard let dto = dtos.first(where: { $0.name == name }) else {
            throw URLError(.badServerResponse)
        }
        
        return dto.toDomain()
    }
    
    
}
