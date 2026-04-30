import SwiftUI

struct MenuContentView: View {
    @Environment(AppModel.self) private var model

    var body: some View {
        @Bindable var model = model

        VStack(alignment: .leading, spacing: 14) {
            header

            Divider()

            section("Layout") {
                Picker("", selection: $model.preset) {
                    ForEach(LayoutPreset.allCases) { preset in
                        Text(preset.displayName).tag(preset)
                    }
                }
                .pickerStyle(.segmented)
                .labelsHidden()
            }

            section("Audio") {
                Toggle("System audio", isOn: $model.systemAudioEnabled)
                Toggle("Microphone", isOn: $model.micAudioEnabled)
            }

            section("Readability") {
                HStack {
                    Text("Native text size")
                    Spacer()
                    Text("\(Int(model.nativeTextHeight))px")
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                }
                Slider(value: $model.nativeTextHeight, in: 10...64, step: 1)

                readabilityReadout
            }

            Divider()

            HStack(spacing: 8) {
                Button(model.overlayVisible ? "Hide overlay" : "Show overlay") {
                    model.overlayVisible.toggle()
                }
                Spacer()
                Button {
                    // TODO(next milestone): start/stop recording
                } label: {
                    Label("Record", systemImage: "record.circle.fill")
                        .foregroundStyle(.red)
                }
                .disabled(true)
            }

            footer
        }
        .padding(16)
        .frame(width: 320)
    }

    private var header: some View {
        HStack {
            Image(systemName: "scissors")
            Text("snipsnap").font(.headline)
            Spacer()
            Text("v0.1").font(.caption).foregroundStyle(.secondary)
        }
    }

    private var footer: some View {
        HStack {
            Spacer()
            Button("Quit") { NSApplication.shared.terminate(nil) }
                .buttonStyle(.borderless)
                .foregroundStyle(.secondary)
        }
    }

    private var readabilityReadout: some View {
        let rendered = model.renderedTextHeight
        let verdict = model.readabilityVerdict
        let color: Color = switch verdict {
        case .readable: .green
        case .tight: .yellow
        case .unreadable: .red
        }
        let word = switch verdict {
        case .readable: "readable"
        case .tight: "tight"
        case .unreadable: "too small"
        }

        return HStack(alignment: .firstTextBaseline) {
            Circle().fill(color).frame(width: 8, height: 8)
            Text("\(Int(model.nativeTextHeight))px → \(String(format: "%.1f", rendered))px on phone — \(word)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    @ViewBuilder
    private func section<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.caption).foregroundStyle(.secondary)
            content()
        }
    }
}

#Preview {
    MenuContentView()
        .environment(AppModel())
}
