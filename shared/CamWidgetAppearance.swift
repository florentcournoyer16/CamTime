import Foundation

struct CamWidgetAppearance: Codable {
    let backgroundStyle: BackgroundStyle
    let accentColor: String
    let fontStyle: FontStyle
}

enum BackgroundStyle: String, Codable {
    case system
    case light
    case dark
}

enum FontStyle: String, Codable {
    case regular
    case rounded
    case serif
}
