//
//  CharacterDetailsViewModel.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import Foundation
import Combine

@MainActor
class CharacterDetailsViewModel:ObservableObject{
    let name: String
    
    @Published var errorMessage: String? = nil
    @Published var isLoading: Bool = false
    @Published var character: CharacterDetails? = nil
    
    private let repository=CharacterRepository()
    
    init(name: String) {
        self.name = name
    }
    
    func fetchCharacterDetails() async{
        isLoading=true
        do{
            character=try await repository.getCharacterDetails(name: name )
        }catch{
           errorMessage="Error ocurred while fetching character details"
        }
        isLoading=false
    }
    
}
