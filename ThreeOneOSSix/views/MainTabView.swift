import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            GamesHomeView()
                .tabItem { Label("Feature", systemImage: "sparkles") }
            AccountView()
                .tabItem { Label("Account", systemImage: "person") }
        }
        .preferredColorScheme(.dark)
    }
}

struct GamesHomeView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 16) {
                        // Header
                        HStack {
                            Image("ATHFluxLogo")
                                .resizable()
                                .frame(width: 44, height: 44)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                            VStack(alignment: .leading, spacing: 2) {
                                Text("ATH FLUX")
                                    .font(.system(size: 18, weight: .black))
                                    .foregroundStyle(ATHTheme.lightGreen)
                                Text("FLUX EDITION")
                                    .font(.system(size: 10, weight: .medium))
                                    .foregroundStyle(ATHTheme.muted)
                            }
                            Spacer()
                            HStack(spacing: 4) {
                                Circle().fill(ATHTheme.green).frame(width: 8, height: 8)
                                Text("ONLINE")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundStyle(ATHTheme.green)
                            }
                        }
                        .padding(.horizontal)

                        // Status cards
                        HStack(spacing: 12) {
                            StatusCard(title: "2", subtitle: "GAME PROFILES")
                            StatusCard(title: "SAFE", subtitle: "RESTORE")
                        }
                        .padding(.horizontal)

                        Text("SELECT GAME")
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundStyle(ATHTheme.muted)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                            .padding(.top, 8)

                        NavigationLink {
                            FeatureListView(game: "Free Fire")
                        } label: {
                            GameCardView(
                                icon: "scope",
                                edition: "GLOBAL EDITION",
                                title: "Free Fire",
                                subtitle: "Manage your ATH FLUX configuration files"
                            )
                        }

                        NavigationLink {
                            FeatureListView(game: "Free Fire Max")
                        } label: {
                            GameCardView(
                                icon: "flame.fill",
                                edition: "MAX EDITION",
                                title: "Free Fire Max",
                                subtitle: "Manage your ATH FLUX configuration files"
                            )
                        }
                    }
                    .padding(.vertical)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct StatusCard: View {
    let title: String
    let subtitle: String
    var body: some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(ATHTheme.lightGreen)
            Text(subtitle)
                .font(.system(size: 10, weight: .medium))
                .foregroundStyle(ATHTheme.muted)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(ATHTheme.green.opacity(0.2), lineWidth: 1))
    }
}

struct GameCardView: View {
    let icon: String
    let edition: String
    let title: String
    let subtitle: String
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(ATHTheme.green.opacity(0.8))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 4) {
                Text(edition)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(ATHTheme.green)
                Text(title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 12))
                    .foregroundStyle(ATHTheme.muted)
                HStack {
                    Circle().fill(ATHTheme.green).frame(width: 6, height: 6)
                    Text("CONFIGURATION READY")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundStyle(ATHTheme.green)
                    Spacer()
                    Text("OPEN PROFILE →")
                        .font(.system(size: 11, weight: .bold))
                        .foregroundStyle(ATHTheme.green)
                }
                .padding(.top, 4)
            }
            Image(systemName: "chevron.right")
                .foregroundStyle(ATHTheme.green)
        }
        .padding(16)
        .background(Color.white.opacity(0.04))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(ATHTheme.green.opacity(0.3), lineWidth: 1))
        .padding(.horizontal)
    }
}

struct FeatureListView: View {
    let game: String
    let features: [String]
    @State private var toggles: [Bool]
    init(game: String, features: [String]) {
        self.game = game
        self.features = features
        _toggles = State(initialValue: Array(repeating: false, count: features.count))
    }
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 12) {
                    Text(game)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.white)
                    Text("ATH FLUX  •  LIVE FROM WEBSITE")
                        .font(.system(size: 12))
                        .foregroundStyle(ATHTheme.muted)
                    ForEach(features.indices, id: \.self) { i in
                        HStack {
                            Image(systemName: toggles[i] ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(ATHTheme.green)
                            VStack(alignment: .leading) {
                                Text(features[i])
                                    .foregroundStyle(.white)
                                Text(game.uppercased())
                                    .font(.system(size: 11))
                                    .foregroundStyle(ATHTheme.muted)
                            }
                            Spacer()
                            Toggle("", isOn: $toggles[i])
                                .labelsHidden()
                                .tint(ATHTheme.green)
                        }
                        .padding()
                        .background(Color.white.opacity(0.04))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
                .padding()
            }
        }
        .navigationTitle(game)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct AccountView: View {
    var body: some View {
        NavigationView {
            ZStack {
                Color.black.ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Account")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundStyle(.white)
                        InfoCard(title: "Status", value: "Active")
                        InfoCard(title: "Valid until", value: "Jan 3, 2027")
                        InfoCard(title: "License key", value: "ATH-XXXX-XXXX")
                        InfoCard(title: "Backend", value: SandboxAccessManager.shared.activeEscape)
                        InfoCard(title: "iOS", value: UIDevice.current.systemVersion)
                    }
                    .padding()
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct InfoCard: View {
    let title: String
    let value: String
    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(ATHTheme.muted)
            Spacer()
            Text(value)
                .foregroundStyle(ATHTheme.lightGreen)
        }
        .padding()
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
