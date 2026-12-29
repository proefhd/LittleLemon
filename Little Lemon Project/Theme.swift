import SwiftUI
import UIKit

extension Color {
    static let lemonGreen = Color(red: 0.29, green: 0.37, blue: 0.34)   // #495E57
    static let lemonYellow = Color(red: 0.96, green: 0.81, blue: 0.08)  // #F4CE14
    static let lemonLight = Color(red: 0.93, green: 0.94, blue: 0.93)   // #EDEFEE
    static let lemonDark = Color(red: 0.20, green: 0.20, blue: 0.20)    // #333333
}

/// Mostra l'immagine degli Assets; se non esiste, mostra un segnaposto con un'emoji.
struct AssetImage: View {
    let name: String
    let emoji: String

    var body: some View {
        if let image = UIImage(named: name) {
            Image(uiImage: image)
                .resizable()
                .scaledToFill()
        } else {
            ZStack {
                Color.lemonLight
                Text(emoji)
                    .font(.system(size: 40))
            }
        }
    }
}

struct LogoView: View {
    var body: some View {
        if let image = UIImage(named: "logo") {
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
                .frame(height: 40)
        } else {
            HStack(spacing: 6) {
                Text("🍋").font(.title)
                Text("LITTLE LEMON")
                    .font(.system(size: 16, weight: .semibold, design: .serif))
                    .tracking(2)
                    .foregroundColor(.lemonGreen)
            }
            .frame(height: 40)
        }
    }
}

struct AvatarView: View {
    let data: Data?
    let size: CGFloat

    var body: some View {
        Group {
            if let data, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else if let image = UIImage(named: "profile") {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .foregroundColor(.lemonGreen)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
    }
}
