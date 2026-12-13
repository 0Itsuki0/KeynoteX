//
//  ConvenienceInitializers.swift
//  KeynoteX
//
//  Created by Itsuki on 2026/12/13.
//

import Foundation

extension PresentationSchema {
    /// width, height: Points, at 72 to the inch.
    public init(
        theme: String = "White",
        slides: Int = 1,
        width: Double = 1920,
        height: Double = 1080
    ) {
        let emptySlide = SlideSchema()

        self.init(
            presetIdentifier: nil,
            slideSize: .init(
                height: height,
                presetIdentifier: nil,
                typeIdentifier: .comAppleAppsContentLanguageSize,
                version: nil,
                width: width
            ),
            slides: Array(repeating: emptySlide, count: slides),
            stylesheet: nil,
            theme: KeynoteThemeSchema(name: theme),
            typeIdentifier: .comAppleAppsContentLanguagePresentation,
            version: nil
        )
    }
}

extension Array where Element == PresetSchema {
    public func jsonData() throws -> Data {
        return try newJSONEncoder().encode(self)
    }

    public init(data: Data) throws {
        self = try newJSONDecoder().decode([Element].self, from: data)
    }

    public init(fromURL url: URL) throws {
        try self.init(data: try Data(contentsOf: url))
    }
}

extension KeynoteThemeSchema {
    public init(name: String) {
        self.init(
            locale: nil,
            name: name,
            presetIdentifier: nil,
            slideLayouts: nil,
            typeIdentifier: .comAppleAppsContentLanguageKeynoteTheme,
            version: nil
        )
    }
}

extension SlideSchema {
    public init() {
        self.init(
            background: nil,
            contents: [],
            depth: nil,
            identifier: nil,
            layout: nil,
            note: nil,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageSlide,
            version: nil
        )
    }
}

extension PositionSchema {
    public init(x: Double, y: Double) {
        self.init(
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguagePosition,
            version: nil,
            x: x,
            y: y
        )
    }
}

extension SizeSchema {
    public init(width: Double, height: Double) {
        self.init(
            height: height,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageSize,
            version: nil,
            width: width
        )
    }
}

extension GeometrySchema {
    public init(
        width: Double,
        height: Double,
        x: Double,
        y: Double,
        angle: Double? = nil
    ) {
        self.init(
            angle: angle,
            flipHorizontally: nil,
            heightValid: nil,
            position: PositionSchema(x: x, y: y),
            presetIdentifier: nil,
            size: SizeSchema(width: width, height: height),
            typeIdentifier: .comAppleAppsContentLanguageGeometry,
            version: nil,
            widthValid: nil
        )
    }

}

extension ColorRGBASchema {
    public init(red: Double, green: Double, blue: Double, alpha: Double? = nil)
    {
        self.init(
            alpha: alpha,
            blue: blue,
            colorSpace: .srgb,
            green: green,
            /// head room cannot be set for srgb
            headroom: nil,
            presetIdentifier: nil,
            red: red,
            typeIdentifier: .comAppleAppsContentLanguageColorRGBA,
            version: nil
        )
    }
}

extension ColorSchema {
    public init(red: Double, green: Double, blue: Double, alpha: Double? = nil)
    {
        self.init(
            presetIdentifier: nil,
            rgba: ColorRGBASchema(
                red: red,
                green: green,
                blue: blue,
                alpha: alpha
            ),
            typeIdentifier: .comAppleAppsContentLanguageColor,
            version: nil
        )
    }
}

extension FillSchema {
    public init(color: ColorSchema) {
        self.init(
            color: color,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageFill,
            version: nil,
            gradient: nil,
            image: nil
        )
    }

    public init(gradient: FillGradientSchema) {
        self.init(
            color: nil,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageFill,
            version: nil,
            gradient: gradient,
            image: nil
        )
    }

    public init(image: FillImageFillSchema) {
        self.init(
            color: nil,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageFill,
            version: nil,
            gradient: nil,
            image: image
        )
    }
}

/// Canvas object contains:
/// - The object itself, such as a shape, text box, image, movie, audio clip, table, chart,
/// connection line, or group. and
/// - a sound attached to a slide.
///
/// Note:
/// 1. If a CanvasObjectSchema contains more than one object (unless they are grouped with group), only one of those will show up correctly.
extension CanvasObjectSchema {
    public init(chart: ChartSchema, audio: AudioSchema? = nil) {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: chart,
            connectionLine: nil,
            group: nil,
            image: nil,
            movie: nil,
            shape: nil,
            table: nil,
            textbox: nil
        )
    }

    public init(connectionLine: ConnectionLineSchema, audio: AudioSchema? = nil)
    {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: nil,
            connectionLine: connectionLine,
            group: nil,
            image: nil,
            movie: nil,
            shape: nil,
            table: nil,
            textbox: nil
        )
    }

    public init(group: GroupSchema, audio: AudioSchema? = nil) {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: nil,
            connectionLine: nil,
            group: group,
            image: nil,
            movie: nil,
            shape: nil,
            table: nil,
            textbox: nil
        )
    }

    public init(image: ImageSchema, audio: AudioSchema? = nil) {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: nil,
            connectionLine: nil,
            group: nil,
            image: image,
            movie: nil,
            shape: nil,
            table: nil,
            textbox: nil
        )
    }

    public init(movie: MovieSchema, audio: AudioSchema? = nil) {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: nil,
            connectionLine: nil,
            group: nil,
            image: nil,
            movie: movie,
            shape: nil,
            table: nil,
            textbox: nil
        )
    }

    public init(shape: ShapeSchema, audio: AudioSchema? = nil) {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: nil,
            connectionLine: nil,
            group: nil,
            image: nil,
            movie: nil,
            shape: shape,
            table: nil,
            textbox: nil
        )
    }

    public init(table: TableSchema, audio: AudioSchema? = nil) {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: nil,
            connectionLine: nil,
            group: nil,
            image: nil,
            movie: nil,
            shape: nil,
            table: table,
            textbox: nil
        )
    }

    public init(textbox: TextboxSchema, audio: AudioSchema? = nil) {
        self.init(
            audio: audio,
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageCanvasObject,
            version: nil,
            chart: nil,
            connectionLine: nil,
            group: nil,
            image: nil,
            movie: nil,
            shape: nil,
            table: nil,
            textbox: textbox
        )
    }
}
