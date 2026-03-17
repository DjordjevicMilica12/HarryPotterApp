//
//  CharacterRepository.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import Foundation


class CharacterRepository{
    let apiClient = APIClient()
    
    func getCharacterList() async throws -> [CharacterListItem]{
        
        let dtos: [CharacterDTO] = try await apiClient.fetch(.characterList)
        
        return dtos.map{ dto in
            CharacterListItem(
                id: dto.id,
                name: dto.name,
                imageURL:dto.image
            )
        }
    }
    
    func getCharacterDetails(name:String) async throws -> CharacterDetails{
        do{
            let dtos: [CharacterDTO] = try await apiClient.fetch(.characterDetails(name: name))
            
            if let dto = dtos.first{
                return map(dto)
            }
        }catch{}
      
        let dtos: [CharacterDTO] = try await apiClient.fetch(.characterList)
        
        guard let dto = dtos.first(where: { $0.name == name }) else {
            throw URLError(.badServerResponse)
        }
        
        return map(dto)
    }
    
    private func map(_ dto: CharacterDTO) -> CharacterDetails{
        let status : String
        if let alive = dto.alive{
            status = alive ? "Alive" : "Dead"
        } else{
            status = "Unknown"
        }
        
        return CharacterDetails(
            id: dto.id,
                   name: dto.name,
                   imageURL: dto.image,
                   status: status,
                   species: dto.species,
                   gender: dto.gender,
                   house: dto.house,
                   dateOfBirth: dto.dateOfBirth,
                   patronus: dto.patronus,
                   actor: dto.actor,
                   ancestry: dto.ancestry
               )
    }
        
    
    
    
    
}
