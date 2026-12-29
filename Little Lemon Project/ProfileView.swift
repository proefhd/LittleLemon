import SwiftUI
import PhotosUI
import UIKit

struct ProfileView: View {
    @EnvironmentObject private var store: UserStore
    @Environment(\.dismiss) private var dismiss

    // Copia di lavoro: viene salvata solo con "Save changes"
    @State private var draft = UserProfile()
    @State private var pickerItem: PhotosPickerItem?
    @State private var alertMessage: String?
    @State private var loaded = false

    var body: some View {
        VStack(spacing: 0) {
            header

            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Personal information")
                        .font(.title3.bold())

                    avatarSection

                    field("First name", text: $draft.firstName)
                    field("Last name", text: $draft.lastName)
                    field("Email", text: $draft.email, keyboard: .emailAddress)
                    field("Phone number", text: $draft.phone, keyboard: .phonePad)

                    Text("Email notifications")
                        .font(.title3.bold())

                    checkbox("Order statuses", isOn: $draft.orderStatuses)
                    checkbox("Password changes", isOn: $draft.passwordChanges)
                    checkbox("Special offers", isOn: $draft.specialOffers)
                    checkbox("Newsletter", isOn: $draft.newsletter)

                    Button {
                        store.logout()
                    } label: {
                        Text("Log out")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.lemonYellow)
                            .foregroundColor(.lemonDark)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .padding(.top, 8)

                    HStack(spacing: 20) {
                        Button("Discard changes") { draft = store.profile }
                            .buttonStyle(OutlineButtonStyle())
                        Button("Save changes", action: save)
                            .buttonStyle(FilledButtonStyle())
                    }
                    .frame(maxWidth: .infinity)
                }
                .padding()
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.25))
                )
                .padding()
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            if !loaded {
                draft = store.profile
                loaded = true
            }
        }
        .task(id: pickerItem) {
            await loadAvatar()
        }
        .alert(alertMessage ?? "", isPresented: Binding(
            get: { alertMessage != nil },
            set: { if !$0 { alertMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        }
    }

    private var header: some View {
        ZStack {
            LogoView()
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "arrow.left")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 40, height: 40)
                        .background(Color.lemonGreen)
                        .clipShape(Circle())
                }
                .accessibilityLabel("Back")
                Spacer()
                AvatarView(data: store.profile.avatarData, size: 46)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }

    private var avatarSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Avatar")
                .font(.caption)
                .foregroundColor(.secondary)
            HStack(spacing: 16) {
                AvatarView(data: draft.avatarData, size: 72)
                PhotosPicker(selection: $pickerItem, matching: .images) {
                    Text("Change")
                        .fontWeight(.semibold)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(Color.lemonGreen)
                        .foregroundColor(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                Button("Remove") {
                    draft.avatarData = nil
                    pickerItem = nil
                }
                .buttonStyle(OutlineButtonStyle())
            }
        }
    }

    private func field(_ title: String,
                       text: Binding<String>,
                       keyboard: UIKeyboardType = .default) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            TextField(title, text: text)
                .keyboardType(keyboard)
                .textInputAutocapitalization(keyboard == .default ? .words : .never)
                .autocorrectionDisabled()
                .modifier(FieldStyle())
        }
    }

    private func checkbox(_ title: String, isOn: Binding<Bool>) -> some View {
        Button {
            isOn.wrappedValue.toggle()
        } label: {
            HStack(spacing: 10) {
                Image(systemName: isOn.wrappedValue ? "checkmark.square.fill" : "square")
                    .font(.title3)
                    .foregroundColor(.lemonGreen)
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.lemonDark)
            }
        }
        .accessibilityAddTraits(isOn.wrappedValue ? .isSelected : [])
    }

    private func save() {
        if draft.firstName.trimmingCharacters(in: .whitespaces).isEmpty {
            alertMessage = "First name is required."
        } else if !Validator.isValidEmail(draft.email) {
            alertMessage = "Please enter a valid email."
        } else if !Validator.isValidPhone(draft.phone) {
            alertMessage = "Please enter a valid phone number."
        } else {
            store.save(draft)
            alertMessage = "Changes saved."
        }
    }

    private func loadAvatar() async {
        guard let pickerItem,
              let data = try? await pickerItem.loadTransferable(type: Data.self),
              let image = UIImage(data: data) else { return }

        // Riduce la foto prima di salvarla in UserDefaults
        let scale = min(1, 400 / max(image.size.width, image.size.height))
        let size = CGSize(width: image.size.width * scale, height: image.size.height * scale)
        let resized = UIGraphicsImageRenderer(size: size).image { _ in
            image.draw(in: CGRect(origin: .zero, size: size))
        }
        draft.avatarData = resized.jpegData(compressionQuality: 0.8)
    }
}

struct OutlineButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .foregroundColor(.lemonGreen)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.lemonGreen, lineWidth: 1)
            )
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}

struct FilledButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(Color.lemonGreen)
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}
