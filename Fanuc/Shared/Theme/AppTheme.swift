import SwiftUI

struct AppTheme {
    // FANUC brand colors — adaptive for light/dark mode
    // fanucYellow is provided by the FanucYellow asset catalog color set

    static let industrialGray = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.55, green: 0.55, blue: 0.55, alpha: 1)
            : UIColor(red: 0.29, green: 0.29, blue: 0.29, alpha: 1)
    })

    static let safetyRed = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.95, green: 0.22, blue: 0.15, alpha: 1)
            : UIColor(red: 0.80, green: 0.0, blue: 0.0, alpha: 1)
    })

    static let safetyGreen = Color(uiColor: UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 0.15, green: 0.75, blue: 0.20, alpha: 1)
            : UIColor(red: 0.0, green: 0.60, blue: 0.0, alpha: 1)
    })

    // LCD and pendant colors stay fixed — they simulate physical hardware
    static let lcdGreen = Color(red: 0, green: 1, blue: 0.255)
    static let pendantDark = Color(red: 0.12, green: 0.12, blue: 0.13)
    static let pendantGray = Color(red: 0.22, green: 0.22, blue: 0.23)
    static let pendantBlue = Color(red: 0.20, green: 0.30, blue: 0.58)
    static let pendantBeige = Color(red: 0.82, green: 0.78, blue: 0.70)
    static let pendantGreen = Color(red: 0.15, green: 0.50, blue: 0.20)
    static let pendantBody = Color(red: 0.18, green: 0.18, blue: 0.19)
    static let pendantBezel = Color(red: 0.30, green: 0.30, blue: 0.31)

    // MARK: - Typography

    enum Typography {
        static let largeTitle: Font = .largeTitle.bold()
        static let title: Font = .title2.bold()
        static let sectionHeader: Font = .title3.bold()
        static let headline: Font = .headline
        static let body: Font = .body
        static let callout: Font = .subheadline
        static let caption: Font = .caption
        static let mono: Font = .system(.body, design: .monospaced)
        static let monoBold: Font = .system(.body, design: .monospaced).bold()
        static let monoCaption: Font = .system(.caption, design: .monospaced)
    }

    // MARK: - Spacing

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
        static let xxl: CGFloat = 32
    }

    // MARK: - Corner Radius

    enum CornerRadius {
        static let sm: CGFloat = 6
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
    }
}
