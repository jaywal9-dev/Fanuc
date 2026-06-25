import SwiftUI

// MARK: - Realistic Pendant Key (3D raised look matching real iPendant)

struct PendantKey: View {
    let label: String
    let icon: String?
    let color: Color
    let textColor: Color
    let fontSize: CGFloat
    let width: CGFloat?
    let height: CGFloat
    let isActive: Bool
    let action: () -> Void

    init(
        _ label: String,
        icon: String? = nil,
        color: Color = .pendantBlue,
        textColor: Color = .white,
        fontSize: CGFloat = 10,
        width: CGFloat? = nil,
        height: CGFloat = 36,
        isActive: Bool = false,
        action: @escaping () -> Void
    ) {
        self.label = label
        self.icon = icon
        self.color = color
        self.textColor = textColor
        self.fontSize = fontSize
        self.width = width
        self.height = height
        self.isActive = isActive
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 2) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: fontSize - 1, weight: .bold))
                }
                Text(label)
                    .font(.system(size: fontSize, weight: .bold, design: .default))
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
            }
            .foregroundStyle(isActive ? .black : textColor)
            .frame(width: width, height: height)
            .frame(maxWidth: width == nil ? .infinity : nil)
            .background(
                ZStack {
                    // Base shadow
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.black.opacity(0.5))
                        .offset(y: 1.5)

                    // Button body
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(
                                colors: isActive
                                    ? [Color.fanucYellow, Color.fanucYellow.opacity(0.85)]
                                    : [color.opacity(1.1), color, color.opacity(0.8)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )

                    // Top highlight
                    RoundedRectangle(cornerRadius: 4)
                        .fill(
                            LinearGradient(
                                colors: [.white.opacity(0.2), .clear],
                                startPoint: .top,
                                endPoint: .center
                            )
                        )
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.black.opacity(0.4), lineWidth: 0.5)
            )
        }
        .accessibilityLabel(label)
    }
}

// MARK: - Numeric Key (beige colored like real pendant)

struct NumericKey: View {
    let label: String
    let width: CGFloat?
    let height: CGFloat
    let action: () -> Void

    init(_ label: String, width: CGFloat? = nil, height: CGFloat = 38, action: @escaping () -> Void) {
        self.label = label
        self.width = width
        self.height = height
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 14, weight: .bold, design: .default))
                .foregroundStyle(Color(white: 0.15))
                .frame(width: width, height: height)
                .frame(maxWidth: width == nil ? .infinity : nil)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.black.opacity(0.4))
                            .offset(y: 1.5)

                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.pendantBeige.opacity(1.05),
                                        Color.pendantBeige,
                                        Color.pendantBeige.opacity(0.85)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )

                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(
                                    colors: [.white.opacity(0.25), .clear],
                                    startPoint: .top,
                                    endPoint: .center
                                )
                            )
                    }
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.black.opacity(0.3), lineWidth: 0.5)
                )
        }
        .accessibilityLabel(label)
    }
}

// MARK: - Arrow Key (blue with arrow icon)

struct ArrowKey: View {
    let direction: String // "chevron.up", "chevron.down", etc.
    let size: CGFloat
    let action: () -> Void

    init(_ direction: String, size: CGFloat = 28, action: @escaping () -> Void) {
        self.direction = direction
        self.size = size
        self.action = action
    }

    private var accessibilityDirection: String {
        switch direction {
        case "chevron.up": "Up"
        case "chevron.down": "Down"
        case "chevron.left": "Left"
        case "chevron.right": "Right"
        default: direction
        }
    }

    var body: some View {
        Button(action: action) {
            Image(systemName: direction)
                .font(.system(size: 10, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: size, height: size)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.black.opacity(0.4))
                            .offset(y: 1.5)

                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(
                                    colors: [Color.pendantBlue.opacity(1.1), Color.pendantBlue, Color.pendantBlue.opacity(0.8)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )

                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(
                                    colors: [.white.opacity(0.15), .clear],
                                    startPoint: .top,
                                    endPoint: .center
                                )
                            )
                    }
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.black.opacity(0.3), lineWidth: 0.5)
                )
        }
        .accessibilityLabel("\(accessibilityDirection) arrow")
    }
}

// MARK: - Legacy support (keep PendantButton and PendantKeyButton working)

struct PendantButton: View {
    let label: String
    let icon: String?
    let color: Color
    let textColor: Color
    let width: CGFloat?
    let height: CGFloat
    let action: () -> Void

    init(
        _ label: String,
        icon: String? = nil,
        color: Color = .pendantGray,
        textColor: Color = .white,
        width: CGFloat? = nil,
        height: CGFloat = 40,
        action: @escaping () -> Void
    ) {
        self.label = label
        self.icon = icon
        self.color = color
        self.textColor = textColor
        self.width = width
        self.height = height
        self.action = action
    }

    var body: some View {
        PendantKey(label, icon: icon, color: color, textColor: textColor, width: width, height: height, action: action)
    }
}

struct PendantKeyButton: View {
    let label: String
    let isActive: Bool
    let size: CGFloat
    let action: () -> Void

    init(_ label: String, isActive: Bool = false, size: CGFloat = 44, action: @escaping () -> Void) {
        self.label = label
        self.isActive = isActive
        self.size = size
        self.action = action
    }

    var body: some View {
        PendantKey(label, color: .pendantGray, width: size, height: size, isActive: isActive, action: action)
    }
}

#Preview {
    VStack(spacing: 12) {
        HStack(spacing: 4) {
            PendantKey("MENU", action: {})
            PendantKey("SELECT", action: {})
            PendantKey("EDIT", action: {})
        }
        HStack(spacing: 4) {
            NumericKey("7", action: {})
            NumericKey("8", action: {})
            NumericKey("9", action: {})
        }
        HStack(spacing: 4) {
            ArrowKey("chevron.up", action: {})
            ArrowKey("chevron.down", action: {})
        }
        PendantKey("FWD", color: .pendantGreen, action: {})
        PendantKey("SHIFT", color: .pendantBlue, fontSize: 11, height: 42, action: {})
    }
    .padding()
    .background(Color.pendantBody)
}
