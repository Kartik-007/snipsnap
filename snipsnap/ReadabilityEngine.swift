import CoreGraphics
import Foundation

/// Core math that translates "what's on your screen" into "how it'll look on a phone"
/// and back. The model: a capture region of width `W` gets scaled by
/// `s = outputWidth / W` when rendered into the target layout, so a text glyph of
/// source height `h` renders at `h * s`.
enum ReadabilityEngine {
    /// Largest capture-region width that still keeps native text readable.
    /// `nativeTextHeight` is the pixel height of a glyph on the user's physical
    /// display (e.g. 20 for a 20px line of text in their browser).
    static func maxCaptureWidth(
        nativeTextHeight: CGFloat,
        preset: LayoutPreset
    ) -> CGFloat {
        guard nativeTextHeight > 0 else { return 0 }
        return nativeTextHeight * preset.outputSize.width / preset.minOutputBodyPx
    }

    /// What text height you'll actually see after scaling.
    static func renderedTextHeight(
        nativeTextHeight: CGFloat,
        captureWidth: CGFloat,
        preset: LayoutPreset
    ) -> CGFloat {
        guard captureWidth > 0 else { return 0 }
        return nativeTextHeight * preset.outputSize.width / captureWidth
    }

    enum Verdict: Sendable {
        case readable, tight, unreadable
    }

    static func verdict(rendered: CGFloat, threshold: CGFloat) -> Verdict {
        if rendered >= threshold { return .readable }
        if rendered >= threshold * 0.75 { return .tight }
        return .unreadable
    }
}
