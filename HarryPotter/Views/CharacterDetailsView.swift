//
//  CharacterDetailsView.swift
//  HarryPotter
//
//  Created by Milica Djordjevic on 16. 3. 2026..
//

import SwiftUI

struct CharacterDetailsView: View {
    
    var name: String
    @StateObject var viewModel: CharacterDetailsViewModel
    
    init(name: String) {
        self.name = name
        _viewModel = StateObject(wrappedValue: CharacterDetailsViewModel(name: name))
    }
    
    var body: some View {
        content
            .task {
                await viewModel.fetchCharacterDetails()
            }
}

@ViewBuilder
private var content: some View{
    if viewModel.isLoading{
        ProgressView()
    } else if let error = viewModel.errorMessage{
        Text(error)
    } else if let character = viewModel.character{
        ScrollView{
            
            VStack(spacing:24){
                //avatar+name
                VStack{
                    CircleImage(imageURL: character.image, sizeWidth: 250, sizeHeight: 250)
                        .overlay(
                            Circle()
                                .stroke(Color(.separator), lineWidth: 3)
                        )
                        .shadow(color: .black.opacity(0.15), radius: 10)
                    
                    VStack(spacing: 4){
                        Text(character.name)
                            .font(.title)
                            .bold()
                        
                        Text("\(character.species) · \(character.gender)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }.padding(.top, 16)
                
                Divider()
                
                HStack(spacing: 4) {
                    StatusCard(label: "Status", value: character.alive ? "Alive" : "Dead")
                    InfoCard(label: "Gender", value: character.gender.rawValue.capitalized)
                    InfoCard(label: "Species", value: character.species.rawValue.capitalized)
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    //Optional data
                    DetailRow(label: "House", value: character.house.isEmpty ? "No data available" : character.house, icon: "house")
                    Divider()
                    DetailRow(label: "Date of birth", value: character.dateOfBirth.isEmpty ? "No data available" : character.dateOfBirth, icon: "calendar")
                    Divider()
                    DetailRow(label: "Patronus", value: character.patronus.isEmpty ? "No data available" : character.patronus, icon: "sparkles")
                    Divider()
                    DetailRow(label: "Actor", value: character.actor.isEmpty ? "No data available" : character.actor, icon: "movieclapper")
                    Divider()
                    DetailRow(label: "Ancestry", value: character.ancestry.isEmpty ? "No data available" : character.ancestry, icon: "person.3")
                }
                .padding()
                .background(Color(.systemBackground))
                .frame(maxWidth: .infinity, alignment: .leading)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(.separator), lineWidth: 1.5)
                )
                .padding(.horizontal)
            }
            .padding(.bottom, 24)
        }
    } else {
        Text("No data")
    }
}
}


struct DetailRow: View {
    var label: String
    var value: String
    var icon: String=""
    
    var body: some View {
        HStack{
            if !icon.isEmpty{
                Image(systemName: icon)
                    .foregroundStyle(.secondary)
                    .frame(width: 20)
            }
            Text("\(label):")
                .fontWeight(.semibold)
                .padding(.leading, 10)
            
            Text("\(value)")
                .foregroundStyle(.secondary)
        }
    }
}

struct StatusCard: View {
    var label: String
    var value: String
    
    private var color: Color{
        switch value{
        case "Alive": return .green
        case "Dead": return .red
        default: return .gray
        }
    }
    
    var body: some View {
        VStack(spacing: 4){
            Text(label)
                .font(.caption2)
                .fontWeight(.medium)
                .textCase(.uppercase)
                .tracking(0.5)
                .foregroundStyle(color)
            
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(color.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

struct InfoCard: View {
    var label: String
    var value: String
    
    var body: some View{
        VStack(spacing:4){
            Text(label)
                .font(.caption2)
                .fontWeight(.medium)
                .textCase(.uppercase)
            
            Text(value)
                .font(.subheadline)
                .fontWeight(.medium)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
    }
}


#Preview {
    CharacterDetailsView(name: "Harry Potter")
}
