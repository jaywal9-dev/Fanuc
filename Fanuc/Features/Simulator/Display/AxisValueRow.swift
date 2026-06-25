import SwiftUI

struct AxisValueRow: View {
    let label: String
    let value: Double
    let unit: String
    let isActive: Bool

    var body: some View {
        HStack {
            Text(label)
                .font(.system(.body, design: .monospaced).bold())
                .foregroundStyle(isActive ? Color.fanucYellow : Color.lcdGreen)
                .frame(width: 30, alignment: .trailing)

            Text(":")
                .foregroundStyle(Color.lcdGreen.opacity(0.5))

            Text(String(format: "%9.3f", value))
                .font(.system(.body, design: .monospaced))
                .foregroundStyle(isActive ? Color.fanucYellow : Color.lcdGreen)
                .frame(width: 110, alignment: .trailing)

            Text(unit)
                .font(.system(.caption2, design: .monospaced))
                .foregroundStyle(Color.lcdGreen.opacity(0.6))
                .frame(width: 30, alignment: .leading)
        }
    }
}

#Preview {
    VStack(spacing: 4) {
        AxisValueRow(label: "J1", value: 45.125, unit: "deg", isActive: true)
        AxisValueRow(label: "J2", value: -12.500, unit: "deg", isActive: false)
        AxisValueRow(label: "J3", value: 0.000, unit: "deg", isActive: false)
    }
    .padding()
    .background(.black)
}
