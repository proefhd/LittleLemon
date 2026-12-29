import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var store: UserStore
    @State private var name = ""
    @State private var email = ""
    @State private var showError = false
    @FocusState private var focusedField: Field?

    private enum Field { case name, email }

    private var trimmedName: String { name.trimmingCharacters(in: .whitespaces) }
    private var trimmedEmail: String { email.trimmingCharacters(in: .whitespaces) }
    private var isFormValid: Bool {
        !trimmedName.isEmpty && Validator.isValidEmail(trimmedEmail)
    }

    var body: some View {
        VStack(spacing: 0) {
            LogoView()
                .padding(.vertical, 8)

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HeroView()
                        .padding()
                        .background(Color.lemonGreen)

                    VStack(alignment: .leading, spacing: 8) {
                        label("Name *")
                        TextField("Your name", text: $name)
                            .textContentType(.givenName)
                            .focused($focusedField, equals: .name)
                            .submitLabel(.next)
                            .onSubmit { focusedField = .email }
                            .modifier(FieldStyle())

                        label("Email *")
                            .padding(.top, 8)
                        TextField("name@example.com", text: $email)
                            .keyboardType(.emailAddress)
                            .textContentType(.emailAddress)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .focused($focusedField, equals: .email)
                            .submitLabel(.go)
                            .onSubmit(register)
                            .modifier(FieldStyle())

                        if showError {
                            Text("Please enter your name and a valid email.")
                                .font(.footnote)
                                .foregroundColor(.red)
                        }

                        Button(action: register) {
                            Text("Next")
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(isFormValid ? Color.lemonYellow : Color.lemonLight)
                                .foregroundColor(.lemonDark)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                        .padding(.top, 16)
                    }
                    .padding(.horizontal)
                }
                .padding(.horizontal, 8)
            }
        }
    }

    private func label(_ text: String) -> some View {
        Text(text)
            .font(.headline)
            .foregroundColor(.gray)
    }

    private func register() {
        guard isFormValid else {
            showError = true
            return
        }
        store.register(name: trimmedName, email: trimmedEmail)
    }
}

struct FieldStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(10)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray.opacity(0.4), lineWidth: 1)
            )
    }
}
