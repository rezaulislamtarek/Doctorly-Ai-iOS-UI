import SwiftUI

struct InteractiveFeature: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let accent: Color
}

enum HomeFeatureData {
    static let all: [InteractiveFeature] = [
        .init(title: "Symptom Checker", subtitle: "AI triage in seconds", icon: "stethoscope", accent: .purple),
        .init(title: "Report Explainer", subtitle: "Upload & decode", icon: "doc.text.magnifyingglass", accent: .blue),
        .init(title: "Health Education", subtitle: "Curated lessons", icon: "book.closed.fill", accent: .teal),
        .init(title: "Cancer Service", subtitle: "Find support", icon: "cross.case.fill", accent: .indigo),
        .init(title: "Pregnancy & Child", subtitle: "Maternal guide", icon: "heart.circle.fill", accent: .pink),
        .init(title: "Medicine Reminder", subtitle: "Smart schedule", icon: "pills.fill", accent: .green),
        .init(title: "Doctor Referral", subtitle: "Trusted network", icon: "person.3.fill", accent: .orange),
        .init(title: "Appointment", subtitle: "Manage visits", icon: "calendar.badge.clock", accent: .mint)
    ]
}
