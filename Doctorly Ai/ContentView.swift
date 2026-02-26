//
//  ContentView.swift
//  Doctorly Ai
//
//  Created by Rezaul Islam on 26/2/26.
//

import SwiftUI

struct ContentView: View {
    private let interactiveFeatures: [InteractiveFeature] = [
        .init(title: "Symptom Checker", subtitle: "AI triage in seconds", icon: "stethoscope", accent: .purple),
        .init(title: "Report Explainer", subtitle: "Upload & decode", icon: "doc.text.magnifyingglass", accent: .blue),
        .init(title: "Health Education", subtitle: "Curated lessons", icon: "book.closed.fill", accent: .teal),
        .init(title: "Cancer Service", subtitle: "Find support", icon: "cross.case.fill", accent: .indigo),
        .init(title: "Pregnancy & Child", subtitle: "Maternal guide", icon: "heart.circle.fill", accent: .pink),
        .init(title: "Medicine Reminder", subtitle: "Smart schedule", icon: "pills.fill", accent: .green),
        .init(title: "Doctor Referral", subtitle: "Trusted network", icon: "person.3.fill", accent: .orange),
        .init(title: "Appointment", subtitle: "Manage visits", icon: "calendar.badge.clock", accent: .mint)
    ]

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

            Text("You can describe how you feel and Docly AI will triage and suggest next steps instantly.")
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
                ForEach(interactiveFeatures) { feature in
                    FeatureCard(feature: feature)
                }
            }
        }
    }

}

private struct InteractiveFeature: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let accent: Color
}

private struct FeatureCard: View {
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

#Preview {
    ContentView()
        .environment(\.colorScheme, .light)
}
