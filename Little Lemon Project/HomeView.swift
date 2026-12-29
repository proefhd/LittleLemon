import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: UserStore
    @State private var selectedCategory: MenuCategory?
    @State private var searchText = ""
    @State private var isSearching = false
    @FocusState private var searchFocused: Bool

    private var filteredItems: [MenuItem] {
        MockData.menu.filter { item in
            (selectedCategory == nil || item.category == selectedCategory) &&
            (searchText.isEmpty || item.title.localizedCaseInsensitiveContains(searchText))
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                header

                ScrollView {
                    VStack(spacing: 0) {
                        hero
                        categories

                        LazyVStack(spacing: 0) {
                            ForEach(filteredItems) { item in
                                Divider()
                                MenuItemRow(item: item)
                            }
                        }
                        .padding(.horizontal)

                        if filteredItems.isEmpty {
                            Text("No dishes found.")
                                .foregroundColor(.secondary)
                                .padding(.top, 30)
                        }
                    }
                }
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    private var header: some View {
        ZStack {
            LogoView()
            HStack {
                Spacer()
                NavigationLink {
                    ProfileView()
                } label: {
                    AvatarView(data: store.profile.avatarData, size: 46)
                }
                .accessibilityLabel("Profile")
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 16) {
            HeroView()

            if isSearching {
                HStack {
                    Image(systemName: "magnifyingglass")
                    TextField("Search menu", text: $searchText)
                        .focused($searchFocused)
                        .autocorrectionDisabled()
                    Button {
                        searchText = ""
                        isSearching = false
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                    }
                    .accessibilityLabel("Close search")
                }
                .foregroundColor(.lemonDark)
                .padding(10)
                .background(Color.lemonLight)
                .clipShape(Capsule())
            } else {
                Button {
                    isSearching = true
                    searchFocused = true
                } label: {
                    Image(systemName: "magnifyingglass")
                        .font(.title2.bold())
                        .foregroundColor(.lemonDark)
                        .frame(width: 52, height: 46)
                        .background(Color.lemonLight)
                        .clipShape(Capsule())
                }
                .accessibilityLabel("Search")
            }
        }
        .padding()
        .background(Color.lemonGreen)
        .padding(.horizontal, 8)
    }

    private var categories: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("ORDER FOR DELIVERY!")
                .font(.headline.weight(.heavy))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(MenuCategory.allCases) { category in
                        let isSelected = selectedCategory == category
                        Button {
                            // Un secondo tocco toglie il filtro
                            selectedCategory = isSelected ? nil : category
                        } label: {
                            Text(category.rawValue)
                                .font(.subheadline.bold())
                                .foregroundColor(isSelected ? .white : .lemonGreen)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 8)
                                .background(isSelected ? Color.lemonGreen : Color.lemonLight)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .padding(.top, 8)
    }
}
