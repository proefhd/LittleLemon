import Foundation

enum MenuCategory: String, CaseIterable, Identifiable {
    case starters = "Starters"
    case mains = "Mains"
    case desserts = "Desserts"
    case drinks = "Drinks"

    var id: String { rawValue }
}

struct MenuItem: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let price: Double
    let category: MenuCategory
    let imageName: String
    let emoji: String
}
