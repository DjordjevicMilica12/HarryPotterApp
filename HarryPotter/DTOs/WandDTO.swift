
struct WandDTO: Decodable {
    let wood: String?
    let core: String?
    let length: Double?
}

extension WandDTO {
    func toDomain() -> Wand {
        Wand(
            wood: wood ?? "",
            core: core ?? "",
            length: length
        )
    }
}
