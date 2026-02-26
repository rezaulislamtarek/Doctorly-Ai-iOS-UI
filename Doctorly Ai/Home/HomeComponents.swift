import SwiftUI

struct FeatureCard: View {
    let feature: InteractiveFeature

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                Circle()
                    .fill(feature.accent.opacity(0.15))
                    .frame(width: 44, height: 44)
                Image(systemName: feature.icon)
                    .font(.headline)
                    .foregroundStyle(feature.accent)
            }
            Text(feature.title)
                .font(.headline)
            Text(feature.subtitle)
                .font(.footnote)
                .foregroundStyle(.secondary)
            Spacer(minLength: 0)
            HStack(spacing: 4) {
                Text("Open")
                    .font(.caption.weight(.semibold))
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
            }
            .foregroundStyle(feature.accent)
        }
        .padding()
        .frame(maxWidth: .infinity, minHeight: 150)
        .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: feature.accent.opacity(0.08), radius: 10, x: 0, y: 8)
    }
}
