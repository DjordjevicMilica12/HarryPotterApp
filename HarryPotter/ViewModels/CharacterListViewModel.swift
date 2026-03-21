//
//  CharacterListViewModel.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import Foundation
import Combine
import Network

@MainActor
class CharacterListViewModel:ObservableObject{
    
    @Published var list: [Character] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    @Published var isRefreshing = false
    
    private var monitor = NWPathMonitor()

    init() {
        monitor.pathUpdateHandler = { [weak self] path in
            guard let self else { return }
            if path.status == .satisfied {
                Task { @MainActor in
                    guard self.list.isEmpty else { return }
                    await self.loadCharacterList()
                }
            }
        }
        monitor.start(queue: DispatchQueue(label: "nm"))
    }
    
    private let repository = CharacterRepository()
    
    func loadCharacterList() async {
        guard list.isEmpty, !isLoading else { return }
        await fetchCharacters()
    }

    func retryLoad() async {
        guard !isLoading else { return }
        errorMessage = nil
        list = []
        await fetchCharacters()
    }

    private func fetchCharacters() async {
        isLoading = true
        do {
            list = try await repository.getCharacterList()
        } catch {
            errorMessage = "Error occured while fetching characters"
        }
        isLoading = false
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
