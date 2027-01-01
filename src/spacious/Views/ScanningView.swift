import SwiftUI

struct ScanningView: View {
    let model: ScanModel
    @State private var spin = false
    @Environment(\.isMotionReduced) private var isMotionReduced

    var body: some View {
        VStack(spacing: 28) {
            ZStack {
                Circle()
                    .stroke(.quaternary, lineWidth: 10)
                if let progress = model.progress {
                    Circle()
                        .trim(from: 0, to: max(0.005, progress))
                        .stroke(Palette.accent, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .animation(.smooth, value: progress)
                } else if isMotionReduced {
                    // A still arc looks stuck, so show a full ring. The counts show progress.
                    Circle()
                        .stroke(Palette.accent.opacity(0.6), lineWidth: 10)
                } else {
                    Circle()
                        .trim(from: 0, to: 0.28)
                        .stroke(AngularGradient(colors: [Palette.accent.opacity(0), Palette.accent],
                                                center: .center),
                                style: StrokeStyle(lineWidth: 10, lineCap: .round))
                        .rotationEffect(.degrees(spin ? 360 : 0))
                        .onAppear {
                            withAnimation(.linear(duration: 1.1).repeatForever(autoreverses: false)) { spin = true }
                        }
                        .onDisappear { spin = false }
                }
                VStack(spacing: 4) {
                    Text(model.scannedBytes.bytes)
                        .font(.system(size: 30, weight: .semibold, design: .rounded))
                        .monospacedDigit()
                        .contentTransition(.numericText(value: Double(model.scannedBytes)))
                    if let progress = model.progress {
                        Text("About \(progress, format: .percent.precision(.fractionLength(0)))")
                            .font(.callout.weight(.medium))
                            .monospacedDigit()
                            .contentTransition(.numericText(value: progress))
                    }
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
    }
}
