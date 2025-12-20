import WidgetKit
import SwiftUI


struct SimpleEntry: TimelineEntry {
    let date: Date
    let daysRemaining: Int
    let message: String
}


private func makeEntry(daysRemaining: Int, message: String) -> SimpleEntry {
    SimpleEntry(
        date: Date(),
        daysRemaining: daysRemaining,
        message: message
    )
}


private func calculateDaysRemaining(to targetDate: Date) -> Int {
    let calendar = Calendar.current
    let startToday = calendar.startOfDay(for: Date())
    let startTarget = calendar.startOfDay(for: targetDate)

    return calendar.dateComponents(
        [.day],
        from: startToday,
        to: startTarget
    ).day ?? 0
}



struct Provider: TimelineProvider {

    private let placeholderMessage = "Bientôt ensemble ❤️"
    private let placeholderDays = 12

    
    private func loadAppearance() -> CamWidgetAppearance {
        let defaults = UserDefaults(suiteName: "group.com.yourapp.camwidget")

        if let data = defaults?.data(forKey: "CamWidgetAppearance"),
           let appearance = try? JSONDecoder().decode(CamWidgetAppearance.self, from: data) {
            return appearance
        }

        // Fallback defaults (VERY important)
        return CamWidgetAppearance(
            backgroundStyle: .system,
            accentColor: "pink",
            fontStyle: .rounded
        )
    }

    

    func placeholder(in context: Context) -> SimpleEntry {
        makeEntry(
            daysRemaining: placeholderDays,
            message: placeholderMessage
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        completion(
            makeEntry(
                daysRemaining: placeholderDays,
                message: placeholderMessage
            )
        )
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> ()) {
        

        // TEMPORAIRE — sera remplacé par Firebase
        let targetDate = Calendar.current.date(
            byAdding: .day,
            value: placeholderDays,
            to: Date()
        )!

        let daysRemaining = calculateDaysRemaining(to: targetDate)

        let entry = makeEntry(
            daysRemaining: daysRemaining,
            message: placeholderMessage
        )

        let nextUpdate = Calendar.current.nextDate(
            after: Date(),
            matching: DateComponents(hour: 0),
            matchingPolicy: .nextTime
        ) ?? Date().addingTimeInterval(86400)

        completion(
            Timeline(entries: [entry], policy: .after(nextUpdate))
        )
    }
}


struct CamWidgetEntryView: View {
    var entry: Provider.Entry

    var body: some View {
        VStack(spacing: 8) {
            Text("On se voit dans")
                .font(.caption)
                .foregroundStyle(.secondary)

            Text("\(entry.daysRemaining)")
                .font(.system(size: 48, weight: .bold))

            Text(entry.daysRemaining == 1 ? "jour" : "jours")
                .font(.headline)

            Text(entry.message)
                .font(.caption2)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}


struct CamWidget: Widget {
    let kind: String = "CamWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            if #available(iOS 26.0, *) {
                CamWidgetEntryView(entry: entry)
                    .containerBackground(.fill.tertiary, for: .widget)
            } else {
                CamWidgetEntryView(entry: entry)
                    .padding()
                    .background()
            }
        }
        .configurationDisplayName("CamWidget")
        .description("Next time we see each other ❤️")
    }
}



#Preview(as: .systemSmall) {
    CamWidget()
} timeline: {
    SimpleEntry(date: .now, daysRemaining: 12, message: "Love you ❤️")
}
