import SwiftUI

struct HomeScreen: View {
    private let features = HomeFeatureData.all

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground)
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    heroHeader
                    aiInsightCard
                    quickActionPanel
                }
                .padding(.vertical, 32)
                .padding(.horizontal, 20)
            }
        }
    }

    private var heroHeader: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Doctorly")
                .font(.title2.weight(.semibold))
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 6) {
                Text("Hi there 👋")
                    .font(.largeTitle.weight(.bold))
                Text("Here is your health cockpit. Continue your care journey with AI guidance.")
                    .font(.callout)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var aiInsightCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Label {
                Text("Symptom checker is ready").font(.headline)
            } icon: {
                Image(systemName: "waveform.path.ecg")
                    .font(.title2)
            }
            .foregroundStyle(.white.opacity(0.9))

            Text("Describe how you feel and Docly AI will triage and suggest next steps instantly.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))

            HStack(spacing: 16) {
                Button(action: {}) {
                    Text("Start AI Chat")
                        .foregroundStyle(.white)
                        .font(.subheadline.weight(.semibold))
                        .padding(.vertical, 8)
                        .padding(.horizontal, 18)
                        .background(.white.opacity(0.15), in: Capsule())
                }

                 
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            LinearGradient(
                colors: [.purple, .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: .purple.opacity(0.2), radius: 20, x: 0, y: 16)
    }

    private var quickActionPanel: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Care tools")
                    .font(.title3.weight(.semibold))
                Spacer()
                 
            }

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 2), spacing: 16) {
                ForEach(features) { feature in
                    FeatureCard(feature: feature)
                }
            }
        }
    }
}

#Preview {
    HomeScreen()
        .environment(\.colorScheme, .light)
}
