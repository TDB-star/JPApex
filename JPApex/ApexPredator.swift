import SwiftUICore

struct ApexPredator: Decodable, Identifiable  {
    let id: Int
    let name: String
    let type: APType
    let latitude: Double
    let longitude: Double
    
    let movies: [String]
    let movieScenes: [MovieScene]
    let link: String
    
    var image: String {
        name.lowercased().replacingOccurrences(of: " ", with: "")
    }
    
    struct MovieScene: Decodable {
        let id: Int
        let movie: String
        let sceneDescription: String
    
    }
}


enum APType: String, Decodable, CaseIterable, Identifiable {
    
    case all
    case land
    case air
    case sea
    
    var id: APType { self }
    
    var backgroundColor: Color {
        switch self {
        case .land:
            return .green
        case .air:
            return .cyan
        case .sea:
            return .indigo
        case .all:
            return .gray
        }
    }
    
    var icon: String {
        switch self {
        case .land:
            return "leaf.fill"
        case .air:
            return "wind"
        case .sea:
            return "drop.fill"
        case .all:
            return "square.stack.3d.up.fill"
        }
    }
}
