import SwiftUI
import WidgetKit


struct ContentView: View {

    
    var body: some View {
        VStack(spacing: 20) {
            Text("Widget Settings")
                .font(.title)

            Button("Apply Widget Style") {
                saveWidgetAppearance()
            }
        }
        .padding()
    }

    
    private func saveWidgetAppearance() {
        let defaults = UserDefaults(suiteName: "group.com.CamTime.CamWidget")


        let appearance = CamWidgetAppearance(
            backgroundStyle: .system,
            accentColor: "pink",
            fontStyle: .rounded
        )

        do {
            let data = try JSONEncoder().encode(appearance)
            defaults?.set(data, forKey: "CamWidgetAppearance")

            WidgetCenter.shared.reloadTimelines(ofKind: "CamWidget")
        } catch {
            print("Failed to save widget appearance:", error)
        }
    }
    
    
}
