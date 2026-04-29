import Foundation
import Observation
import SwiftUI

@MainActor
@Observable
final class AppModel {
    var preset: LayoutPreset = .fullReel
    var nativeTextHeight: CGFloat = 20
    var captureWidth: CGFloat = 1080
    var systemAudioEnabled: Bool = true
    var micAudioEnabled: Bool = false
    var overlayVisible: Bool = false

    var renderedTextHeight: CGFloat {
        ReadabilityEngine.renderedTextHeight(
            nativeTextHeight: nativeTextHeight,
            captureWidth: captureWidth,
            preset: preset
        )
    }

    var readabilityVerdict: ReadabilityEngine.Verdict {
        ReadabilityEngine.verdict(
            rendered: renderedTextHeight,
            threshold: preset.minOutputBodyPx
        )
    }

    func snapToReadableMax() {
        captureWidth = ReadabilityEngine.maxCaptureWidth(
            nativeTextHeight: nativeTextHeight,
            preset: preset
        )
    }
}
