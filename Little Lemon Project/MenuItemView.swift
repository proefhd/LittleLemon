import SwiftUI

struct MenuItemRow: View {
    let item: MenuItem

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text(item.title)
                    .font(.headline)
                Text(item.description)
                    .font(.subheadline)
                    .foregroundColor(.lemonGreen)
                    .lineLimit(2)
                Text(item.price, format: .currency(code: "USD"))
                    .fontWeight(.medium)
                    .foregroundColor(.lemonGreen)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            AssetImage(name: item.imageName, emoji: item.emoji)
                .frame(width: 72, height: 72)
                .clipped()
        }
        .padding(.vertical, 16)
    }
}
