import Foundation

enum MockData {
    static let menu: [MenuItem] = [
        MenuItem(title: "Greek Salad",
                 description: "The famous greek salad of crispy lettuce, peppers, olives and our Chicago style feta cheese.",
                 price: 12.99, category: .starters, imageName: "greekSalad", emoji: "🥗"),
        MenuItem(title: "Bruschetta",
                 description: "Grilled bread smeared with garlic, topped with fresh tomatoes, basil and olive oil.",
                 price: 7.99, category: .starters, imageName: "bruschetta", emoji: "🍅"),
        MenuItem(title: "Grilled Fish",
                 description: "Barbequed catch of the day with red onion, crisp capers and chive creme fraiche.",
                 price: 20.00, category: .mains, imageName: "grilledFish", emoji: "🐟"),
        MenuItem(title: "Pasta",
                 description: "Penne with fried aubergines, tomato sauce, fresh chilli, garlic, basil and salted ricotta.",
                 price: 18.99, category: .mains, imageName: "pasta", emoji: "🍝"),
        MenuItem(title: "Lemon Chicken",
                 description: "Roasted chicken with lemon, oregano and baby potatoes.",
                 price: 17.50, category: .mains, imageName: "lemonChicken", emoji: "🍗"),
        MenuItem(title: "Lemon Dessert",
                 description: "Grandma's recipe: a soft lemon cake made with our own lemon curd.",
                 price: 6.99, category: .desserts, imageName: "lemonDessert", emoji: "🍰"),
        MenuItem(title: "Baklava",
                 description: "Layers of filo pastry with walnuts, pistachios and honey syrup.",
                 price: 5.50, category: .desserts, imageName: "baklava", emoji: "🍯"),
        MenuItem(title: "Homemade Lemonade",
                 description: "Freshly squeezed lemons, a touch of sugar and mint leaves.",
                 price: 4.50, category: .drinks, imageName: "lemonade", emoji: "🍋"),
        MenuItem(title: "Greek Coffee",
                 description: "Slow brewed, strong and served in a small cup.",
                 price: 3.50, category: .drinks, imageName: "greekCoffee", emoji: "☕️")
    ]
}
