import SwiftUI

struct HeroView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Little Lemon")
                .font(.system(size: 40, weight: .semibold, design: .serif))
                .foregroundColor(.lemonYellow)

            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Chicago")
                        .font(.system(size: 28, design: .serif))
                    Text("We are a family owned Mediterranean restaurant, focused on traditional recipes served with a modern twist.")
                        .font(.subheadline)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, alignment: .leading)

                AssetImage(name: "hero", emoji: "🍽️")
                    .frame(width: 120, height: 130)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .padding(.top, 10)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
