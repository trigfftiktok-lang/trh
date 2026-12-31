import SwiftUI

struct FeatureListView: View {
    let game: String
    @State private var features: [RemoteFeature] = []
    @State private var isLoading = true
    @State private var statusText = "Listening to website"

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 0) {
                // Header
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left")
                            .foregroundStyle(ATHTheme.green)
                    }
                    Spacer()
                    Text(game)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(.white)
                    Spacer()
                    Button("Refresh") {
                        Task { await loadFeatures() }
                    }
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(ATHTheme.green)
                }
                .padding()

                ScrollView {
                    VStack(spacing: 12) {
                        HStack {
                            Image(systemName: game.contains("Max") ? "flame.fill" : "scope")
                                .foregroundStyle(ATHTheme.green)
                            VStack(alignment: .leading) {
                                Text(game)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundStyle(.white)
                                Text("ATH FLUX  •  LIVE FROM WEBSITE")
                                    .font(.system(size: 12))
                                    .foregroundStyle(ATHTheme.muted)
                            }
                            Spacer()
                        }
                        .padding(.horizontal)

                        if isLoading {
                            ProgressView()
                                .tint(ATHTheme.green)
                                .padding()
                        } else if features.isEmpty {
                            Text("No features published yet")
                                .foregroundStyle(ATHTheme.muted)
                                .padding()
                        } else {
                            ForEach($features) { $feature in
                                FeatureToggleRow(feature: $feature) { enabled in
                                    Task { await applyOrRestore(feature: feature, enabled: enabled) }
                                }
                            }
                        }

                        HStack {
                            Circle().fill(ATHTheme.green).frame(width: 8, height: 8)
                            Text(statusText)
                                .font(.system(size: 13))
                                .foregroundStyle(ATHTheme.muted)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.white.opacity(0.04))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .padding(.horizontal)

                        Text("ON applies the website package into the game. OFF restores the previous state. Features only appear when published on the website.")
                            .font(.system(size: 11))
                            .foregroundStyle(ATHTheme.muted)
                            .padding(.horizontal)
                    }
                    .padding(.vertical)
                }
            }
        }
        .navigationBarHidden(true)
        .task { await loadFeatures() }
    }

    private func loadFeatures() async {
        isLoading = true
        // TODO: GET https://ath-flux-control.rasedog.workers.dev/api/features?game=\(game)
        // Parse RemoteFeature list
        try? await Task.sleep(nanoseconds: 600_000_000)
        features = [] // empty until website publishes
        isLoading = false
        statusText = "Synced from website."
    }

    private func applyOrRestore(feature: RemoteFeature, enabled: Bool) async {
        statusText = enabled ? "Applying \(feature.name)..." : "Restoring \(feature.name)..."
        // TODO: Download patch from R2 via /api/device/file/:id
        // Use SandboxAccessManager to write into Free Fire container
        // On restore, write back original backup
        try? await Task.sleep(nanoseconds: 800_000_000)
        statusText = enabled ? "Applied \(feature.name)" : "Restored \(feature.name)"
    }
}

struct RemoteFeature: Identifiable, Codable {
    let id: String
    let name: String
    let game: String
    let fileId: String?
    var isEnabled: Bool = false
}

struct FeatureToggleRow: View {
    @Binding var feature: RemoteFeature
    let onToggle: (Bool) -> Void

    var body: some View {
        HStack {
            Image(systemName: feature.isEnabled ? "checkmark.circle.fill" : "circle")
                .foregroundStyle(ATHTheme.green)
            VStack(alignment: .leading, spacing: 2) {
                Text(feature.name)
                    .foregroundStyle(.white)
                Text(feature.game.uppercased())
                    .font(.system(size: 11))
                    .foregroundStyle(ATHTheme.muted)
            }
            Spacer()
            Toggle("", isOn: Binding(
                get: { feature.isEnabled },
                set: { newValue in
                    feature.isEnabled = newValue
                    onToggle(newValue)
                }
            ))
            .labelsHidden()
            .tint(ATHTheme.green)
        }
        .padding()
        .background(Color.white.opacity(0.04))
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .padding(.horizontal)
    }
}
