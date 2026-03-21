import Foundation

struct CharacterDTO: Decodable {
    let id: String?
    let name: String?
    let alternateNames: [String]?
    let species: Species?
    let gender: Gender?
    let house: String?
    let dateOfBirth: String?
    let yearOfBirth: Int?
    let wizard: Bool?
    let ancestry: String?
    let eyeColour: String?
    let hairColour: String?
    let wand: WandDTO?
    let patronus: String?
    let hogwartsStudent: Bool?
    let hogwartsStaff: Bool?
    let actor: String?
    let alternateActors: [String]?
    let alive: Bool?
    let image: String?
}

extension CharacterDTO {
    func toDomain() -> Character {
        Character(
            id: id ?? UUID().uuidString,
            name: name ?? "Unknown",
            alternateNames: alternateNames ?? [],
            species: species ?? .unknown,
            gender: gender ?? .unknown,
            house: house ?? "",
            dateOfBirth: dateOfBirth ?? "",
            yearOfBirth: yearOfBirth,
            wizard: wizard ?? false,
            ancestry: ancestry ?? "",
            eyeColour: eyeColour ?? "",
            hairColour: hairColour ?? "",
            wand: wand?.toDomain(),
            patronus: patronus ?? "",
            hogwartsStudent: hogwartsStudent ?? false,
            hogwartsStaff: hogwartsStaff ?? false,
            actor: actor ?? "",
            alternateActors: alternateActors ?? [],
            alive: alive ?? false,
            image: image ?? ""
        )
    }
}
