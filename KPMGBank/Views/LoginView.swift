import SwiftUI

struct LoginView: View {
    let session: AppSession
    @State private var model = LoginViewModel()
    @FocusState private var focusedField: Field?

    fileprivate enum Field {
        case username
        case password
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    LoginHeader()
                    LoginForm(
                        username: $model.username,
                        password: $model.password,
                        errorMessage: model.errorMessage,
                        focusedField: $focusedField,
                        onLogin: logIn
                    )
                }
                .padding(.horizontal, 24)
                .padding(.top, 48)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Sign in")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func logIn() {
        focusedField = nil
        if model.login() {
            session.logIn()
        }
    }
}

private struct LoginHeader: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "building.columns.circle.fill")
                .font(.system(size: 72))
                .foregroundStyle(.indigo)
                .accessibilityHidden(true)
            Text("Welcome to Horizon Bank")
                .font(.title2.bold())
                .multilineTextAlignment(.center)
            Text("**Use testuser and Password123 to access the demo.**")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
    }
}

private struct LoginForm: View {
    @Binding var username: String
    @Binding var password: String
    @State private var isPasswordVisible = false
    let errorMessage: String?
    let focusedField: FocusState<LoginView.Field?>.Binding
    let onLogin: () -> Void

    var body: some View {
        VStack(spacing: 18) {
            TextField("Username", text: $username)
                .textContentType(.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .focused(focusedField, equals: .username)
                .submitLabel(.next)
                .onSubmit { focusedField.wrappedValue = .password }
                .accessibilityLabel("Username")

            HStack(spacing: 0) {
                Group {
                    if isPasswordVisible {
                        TextField("Password", text: $password)
                    } else {
                        SecureField("Password", text: $password)
                    }
                }
                .textFieldStyle(.plain)
                .textContentType(.password)
                .focused(focusedField, equals: .password)
                .submitLabel(.go)
                .onSubmit(onLogin)
                .accessibilityLabel("Password")

                Button {
                    isPasswordVisible.toggle()
                } label: {
                    Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                        .foregroundStyle(.secondary)
                        .frame(width: 44, height: 44)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isPasswordVisible ? "Hide password" : "Show password")
            }
            .padding(.leading, 12)
            .background(.background, in: RoundedRectangle(cornerRadius: 6))
            .overlay {
                RoundedRectangle(cornerRadius: 6)
                    .stroke(Color(.separator), lineWidth: 0.5)
            }

            if let errorMessage {
                Label(errorMessage, systemImage: "exclamationmark.circle.fill")
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .accessibilityIdentifier("loginError")
            }

            Button(action: onLogin) {
                Text("Login")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .accessibilityIdentifier("loginButton")
        }
        .textFieldStyle(.roundedBorder)
    }
}
