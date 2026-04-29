import CoreGraphics
import Foundation

enum LayoutPreset: String, CaseIterable, Identifiable, Codable, Sendable {
    case fullReel
    case halfReel
    case pipBubble

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .fullReel: "Full 9:16"
        case .halfReel: "Top half 9:8"
        case .pipBubble: "PiP bubble"
        }
    }

    var outputSize: CGSize {
        switch self {
        case .fullReel: CGSize(width: 1080, height: 1920)
        case .halfReel: CGSize(width: 1080, height: 960)
        case .pipBubble: CGSize(width: 540, height: 960)
        }
    }

    var aspectRatio: CGFloat {
        outputSize.width / outputSize.height
    }

    /// Minimum body-text height (in output pixels at `outputSize.width`) we
    /// consider readable on a phone. Derived from 28px body-text guidance at
    /// 1080 width (TryMyPost 2026 reels safe-zone guide).
    var minOutputBodyPx: CGFloat {
        let base: CGFloat = 28
        // For lower-res presets (PiP), scale the threshold down proportionally
        // since the clip ultimately appears smaller on the phone anyway.
        return base * (outputSize.width / 1080)
    }
}
