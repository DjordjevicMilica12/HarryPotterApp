//
//  CharacterListViewModel.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import Foundation
import Combine

@MainActor
class CharacterListViewModel:ObservableObject{
    
    @Published var list: [CharacterListItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var isRefreshing = false
    
    private let repository = CharacterRepository()
    
    func loadCharacterList() async {
        isLoading=true
        do{
            list = try await repository.getCharacterList()
        }catch{
            errorMessage="Error occured while fetching characters"
        }
        isLoading=false
    }
    
    func refreshCharacterList() async {
        isRefreshing=true
        errorMessage=nil
        
        do{
            list=try await repository.getCharacterList()
        }catch{
            errorMessage="Error occurred while refreshing"
        }
        isRefreshing=false
    }
    
}
