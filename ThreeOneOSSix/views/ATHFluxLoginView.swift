import SwiftUI

struct ATHFluxLoginView: View {
    @ObservedObject var manager: LicenseManager
    @State private var key = ""
    @FocusState private var keyFocused: Bool
    @State private var remember = true

    private var canSubmit: Bool {
        !key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !manager.isBusy
    }

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 0) {
                Spacer(minLength: 40)

                Image("ATHFluxLogo")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 96, height: 96)
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 22)
                            .stroke(ATHTheme.green.opacity(0.6), lineWidth: 1)
                    )
                    .shadow(color: ATHTheme.green.opacity(0.4), radius: 12)

                Text("ATH FLUX")
                    .font(.system(size: 28, weight: .black, design: .rounded))
                    .foregroundStyle(ATHTheme.lightGreen)
                    .padding(.top, 12)

                Text("PREMIUM ACCESS")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundStyle(ATHTheme.muted)
                    .padding(.top, 4)

                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Image(systemName: "lock.fill")
                            .foregroundStyle(ATHTheme.green)
                        VStack(alignment: .leading, spacing: 2) {
                            Text("SECURE ACCESS")
                                .font(.system(size: 14, weight: .bold))
                                .foregroundStyle(.white)
                            Text("Enter your license key to continue")
                                .font(.system(size: 12))
                                .foregroundStyle(ATHTheme.muted)
                        }
                        Spacer()
                    }

                    Text("LICENSE KEY")
                        .font(.system(size: 11, weight: .bold, design: .monospaced))
                        .foregroundStyle(ATHTheme.muted)

                    HStack {
                        Image(systemName: "key.fill")
                            .foregroundStyle(ATHTheme.green)
                        TextField("Paste your access key", text: $key)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .focused($keyFocused)
                            .foregroundStyle(.white)
                    }
                    .padding()
                    .background(Color.white.opacity(0.06))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                    Toggle(isOn: $remember) {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(ATHTheme.green)
                            Text("Remember this device")
                                .foregroundStyle(.white)
                        }
                    }
                    .tint(ATHTheme.green)

                    Button(action: { manager.verify(key: key) }) {
                        HStack {
                            if manager.isBusy {
                                ProgressView().tint(.black)
                            } else {
                                Image(systemName: "arrow.right")
                            }
                            Text(manager.isBusy ? "VERIFYING..." : "CONTINUE")
                                .font(.system(size: 15, weight: .bold))
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(canSubmit ? ATHTheme.green : Color.white.opacity(0.1))
                        .foregroundStyle(canSubmit ? .black : ATHTheme.muted)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(!canSubmit)

                    if let error = manager.errorMessage {
                        HStack {
                            Image(systemName: "info.circle")
                            Text(error)
                        }
                        .font(.system(size: 13))
                        .foregroundStyle(.orange)
                        .padding(.top, 4)
                    }
                }
                .padding(20)
                .background(Color.white.opacity(0.04))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(ATHTheme.green.opacity(0.3), lineWidth: 1)
                )
                .padding(.horizontal, 20)
                .padding(.top, 24)

                Text("ATH FLUX  •  SECURE LICENSE SYSTEM")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(ATHTheme.muted)
                    .padding(.top, 20)

                Spacer()
            }
        }
        .preferredColorScheme(.dark)
    }
}
