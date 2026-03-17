//
//  CharacterListView.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//
import SwiftUI

struct CharacterListView: View {
    @StateObject var viewModel = CharacterListViewModel()
    @State private var searchQuery: String = ""
     
    var filteredCharacters: [CharacterListItem] {
        if searchQuery.isEmpty {
            return viewModel.list
        } else {
            return viewModel.list.filter {
                $0.name.localizedCaseInsensitiveContains(searchQuery)
            }
        }
    }
    
    var body: some View {
        NavigationStack{
            
            VStack(spacing:0){
                HStack{
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    TextField("Search characters", text: $searchQuery)
                }
                .padding(10)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
           
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.errorMessage {
                    Text(error)
                    Button("try again"){
                        Task{
                            await viewModel.loadCharacterList()
                        }
                    }
                } else if filteredCharacters.isEmpty && !searchQuery.isEmpty{
                    
                    VStack(spacing: 12){
                        Image(systemName: "magnifyingglass")
                            .font(.largeTitle)
                            .foregroundStyle(.secondary)
                        
                        Text("No results")
                            .font(.headline)
                        
                        Text("Try searching for another character")
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    
                } else {
                    
                    List(filteredCharacters, id: \.id) { character in
                        NavigationLink{
                            CharacterDetailsView(name: character.name)
                        } label: {
                            HStack {
                                CircleImage(imageURL: character.imageURL)
                                Text(character.name)
                            }
                        }
                    }.refreshable {
                        await viewModel.refreshCharacterList()
                    }
                }
            }.navigationTitle("Characters")
             .task {
                await viewModel.loadCharacterList()
                }
            }
        }
    }
}

#Preview {
    CharacterListView()
}
