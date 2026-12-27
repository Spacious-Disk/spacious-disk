import SwiftUI

struct ScanningView: View {
    let model: ScanModel
    @State private var spin = false

    var body: some View {
        VStack(spacing: 28) {
            ZStack {
                Circle()
                    .stroke(.quaternary, lineWidth: 10)
                Circle()
                    .trim(from: 0, to: 0.28)
                    .stroke(AngularGradient(colors: [Palette.accent.opacity(0), Palette.accent],
                                            center: .center),
                            style: StrokeStyle(lineWidth: 10, lineCap: .round))
                    .rotationEffect(.degrees(spin ? 360 : 0))
                VStack(spacing: 4) {
                    Text(model.scannedBytes.bytes)
                        .font(.system(size: 30, weight: .semibold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText(value: Double(model.scannedBytes)))
                    Text("\(model.scannedFiles.formatted()) files")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                        .monospacedDigit()
                        .contentTransition(.numericText(value: Double(model.scannedFiles)))
                }
            }
            .frame(width: 210, height: 210)

            VStack(spacing: 6) {
                Text("Measuring \(model.location.title)…")
                    .font(.title3.weight(.medium))
                Text(model.currentPath)
                    .font(.caption.monospaced())
                    .foregroundStyle(.tertiary)
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .frame(maxWidth: 460)
            }

            Button("Stop Scan", role: .cancel) { model.cancel() }
                .controlSize(.large)
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            withAnimation(.linear(duration: 1.1).repeatForever(autoreverses: false)) { spin = true }
        }
    }
}
