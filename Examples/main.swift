//
//  main.swift
//  KeynoteX
//
//  Created by Itsuki on 2026/12/11.
//

/// Developer Doc:  https://developer.apple.com/documentation/keynoteinterchangeformat

import AppKit
import KeynoteX

private func resourceURL(name: String, ext: String) -> URL? {
    return Bundle.module.url(
        forResource: name,
        withExtension: ext,
        subdirectory: "Resources"
    )
}

private func save(_ keynote: KeynoteDocument) {
    do {
        let url = URL.desktopDirectory.appending(
            path: "DemoKeyx/presentation.keyx"
        )
        try? FileManager.default.removeItem(at: url)
        try keynote.save(to: url)
        print("Keynote saved to ", url)
        NSWorkspace.shared.activateFileViewerSelecting([url])
    } catch {
        print("Error saving keynote: ", error)
    }
}

private func red() -> ColorSchema {
    return ColorSchema(red: 1, green: 0, blue: 0, alpha: 1)
}

/// Create an empty document with default
private func createEmptyDefault() {
    let keynote = KeynoteDocument()
    save(keynote)
}

/// Create an empty document with theme / slide number / size
private func createEmptyCustom() {
    let keynote = KeynoteDocument(
        theme: "Black",
        slides: 2,
        width: 600,
        height: 360
    )
    save(keynote)
}

private func loadFromURL() {
    guard
        let url = resourceURL(
            name: "presentation",
            ext: "keyx"
        )
    else {
        print("Sample keyx file not found.")
        return
    }

    do {
        let keynote = try KeynoteDocument(url: url)
        save(keynote)
    } catch {
        print("Error loading keyx:", error)
    }
}

private func withTextShapeData() {
    var keynote = KeynoteDocument()
    var slide = SlideSchema()
    if slide.contents == nil {
        slide.contents = []
    }

    /// plain text
    let plainText = TextSchema(
        paragraphs: nil,
        presetIdentifier: nil,
        typeIdentifier: .comAppleAppsContentLanguageText,
        version: nil,
        string: "Plain string",
        textRuns: nil
    )

    slide.contents?.append(
        SlideObjectSchema(
            instructionalText: nil,
            isLocked: false,
            object: CanvasObjectSchema(
                audio: nil,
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
                textbox: TextboxSchema(
                    aspectRatioLocked: nil,
                    caption: nil,
                    description: nil,
                    fill: nil,
                    geometry: GeometrySchema(
                        width: 240,
                        height: 40,
                        x: 50,
                        y: 50
                    ),
                    identifier: nil,
                    layoutProperties: nil,
                    opacity: nil,
                    paragraphProperties: nil,
                    presetIdentifier: nil,
                    reflection: nil,
                    shadow: nil,
                    stroke: nil,
                    text: plainText,
                    title: nil,
                    titleIsPositionedOnTop: nil,
                    typeIdentifier: .comAppleAppsContentLanguageTextbox,
                    version: nil
                )
            ),
            placeholderInfo: nil,
            presetIdentifier: nil,
            sourceKind: nil,
            typeIdentifier: .comAppleAppsContentLanguageSlideObject,
            version: nil
        )
    )

    /// styled text
    let styledText = TextSchema(
        paragraphs: nil,
        presetIdentifier: nil,
        typeIdentifier: .comAppleAppsContentLanguageText,
        version: nil,
        string: nil,
        textRuns: [
            TextRunSchema(
                presetIdentifier: nil,
                string: "Red",
                style: .init(
                    backgroundColor: red(),
                    baseline: nil,
                    baselineShift: nil,
                    bold: true,
                    capitalization: nil,
                    characterFill: nil,
                    characterFillShouldFillContainer: nil,
                    compatibilityFontName: nil,
                    emphasisMark: nil,
                    fontFeatures: nil,
                    fontName: nil,
                    fontSize: 84,
                    isNamedPointSize: nil,
                    italic: true,
                    language: nil,
                    ligatures: nil,
                    presetIdentifier: nil,
                    shadow: nil,
                    strikethrough: nil,
                    strikethroughColor: nil,
                    strikethroughWidth: nil,
                    stroke: nil,
                    tracking: nil,
                    typeIdentifier:
                        .comAppleAppsContentLanguageCharacterProperties,
                    underline: nil,
                    underlineColor: nil,
                    version: nil,
                    wordStrikethrough: nil,
                    wordUnderline: nil,
                    writingDirection: nil
                ),
                typeIdentifier: .comAppleAppsContentLanguageTextRun,
                version: nil
            )
        ]
    )

    slide.contents?.append(
        SlideObjectSchema(
            instructionalText: nil,
            isLocked: false,
            object: CanvasObjectSchema(
                audio: nil,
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
                textbox: TextboxSchema(
                    aspectRatioLocked: nil,
                    caption: nil,
                    description: nil,
                    fill: nil,
                    geometry: GeometrySchema(
                        width: 240,
                        height: 100,
                        x: 160,
                        y: 120,
                        angle: 30
                    ),
                    identifier: nil,
                    layoutProperties: nil,
                    opacity: nil,
                    paragraphProperties: nil,
                    presetIdentifier: nil,
                    reflection: nil,
                    shadow: nil,
                    stroke: nil,
                    text: styledText,
                    title: nil,
                    titleIsPositionedOnTop: nil,
                    typeIdentifier: .comAppleAppsContentLanguageTextbox,
                    version: nil
                )
            ),
            placeholderInfo: nil,
            presetIdentifier: nil,
            sourceKind: nil,
            typeIdentifier: .comAppleAppsContentLanguageSlideObject,
            version: nil
        )
    )

    /// shape: red rect
    let shape = ShapeSchema(
        aspectRatioLocked: nil,
        caption: nil,
        description: nil,
        fill: FillSchema(
            color: red(),
            presetIdentifier: nil,
            typeIdentifier: .comAppleAppsContentLanguageFill,
            version: nil,
            gradient: nil,
            image: nil
        ),
        geometry: GeometrySchema(
            width: 200,
            height: 200,
            x: 160,
            y: 400,
            angle: -30
        ),
        head: nil,
        identifier: nil,
        layoutProperties: nil,
        opacity: 0.8,
        paragraphProperties: nil,
        path: nil,
        presetIdentifier: nil,
        reflection: nil,
        shadow: nil,
        stroke: nil,
        tail: nil,
        text: nil,
        title: nil,
        titleIsPositionedOnTop: nil,
        typeIdentifier: .comAppleAppsContentLanguageShape,
        version: nil
    )

    slide.contents?.append(
        SlideObjectSchema(
            instructionalText: nil,
            isLocked: false,
            object: CanvasObjectSchema(
                audio: nil,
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
            ),
            placeholderInfo: nil,
            presetIdentifier: nil,
            sourceKind: nil,
            typeIdentifier: .comAppleAppsContentLanguageSlideObject,
            version: nil
        )
    )

    /// Image
    if let url = resourceURL(
        name: "pikachu",
        ext: "png"
    ) {
        /// alternatively, you can also base64 inline
        do {
            try keynote.addResource(file: url, identifier: nil)
            let resource = ResourceSchema(
                base64Encoded: nil,
                presetIdentifier: nil,
                typeIdentifier: .comAppleAppsContentLanguageResource,
                version: nil,
                resourceIndirect: ResourceIndirectResourceSchema(
                    filename: "pikachu.png",
                    identifier: nil,
                    premiumResourceInfo:
                        nil,
                    presetIdentifier: nil,
                    typeIdentifier:
                        .comAppleAppsContentLanguageResourceIndirectResource,
                    version: nil
                )
            )

            let image = ImageSchema(
                aspectRatioLocked: true,
                caption: nil,
                description: "My Pikachu",
                geometry: GeometrySchema(
                    width: 400,
                    height: 300,
                    x: 1400,
                    y: 700
                ),
                identifier: nil,
                instantAlphaPath: nil,
                isPlaceholder: nil,
                mask: nil,
                opacity: nil,
                presetIdentifier: nil,
                reflection: nil,
                resource: resource,
                shadow: nil,
                stroke: nil,
                title: nil,
                titleIsPositionedOnTop: nil,
                typeIdentifier: .comAppleAppsContentLanguageImage,
                version: nil,
                wasMediaReplaced: nil
            )

            slide.contents?.append(
                SlideObjectSchema(
                    instructionalText: nil,
                    isLocked: false,
                    object: CanvasObjectSchema(
                        audio: nil,
                        presetIdentifier: nil,
                        typeIdentifier:
                            .comAppleAppsContentLanguageCanvasObject,
                        version: nil,
                        chart: nil,
                        connectionLine: nil,
                        group: nil,
                        image: image,
                        movie: nil,
                        shape: nil,
                        table: nil,
                        textbox: nil
                    ),
                    placeholderInfo: nil,
                    presetIdentifier: nil,
                    sourceKind: nil,
                    typeIdentifier: .comAppleAppsContentLanguageSlideObject,
                    version: nil
                )
            )

        } catch {
            print("Error adding resource: ", error)
        }
    } else {
        print("image not found.")
    }

    if keynote.slides.isEmpty {
        keynote.slides.append(slide)
    } else {
        keynote.slides[0] = slide
    }

    save(keynote)
}

/// Style shapes with a preset
/// This example declares a preset that gives shapes a blue fill, and two shapes that adopt it.
/// The first shape writes no fill of its own, so it inherits the preset’s blue.
/// The second shape writes its own fill, which takes precedence, so it’s orange; it still inherits any other property the preset supplies.
private func withPreset() {
    let presetIdentifier = "redShape"
    let fill = FillSchema(
        color: red(),
        presetIdentifier: nil,
        typeIdentifier: .comAppleAppsContentLanguageFill,
        version: nil,
        gradient: nil,
        image: nil
    )
    guard let jsonValue = JSONValue.encoded(fill) else {
        print("Fail to get JSONValue for fill preset")
        return
    }
    let preset = PresetSchema(
        displayName: "Red Shape",
        identifier: presetIdentifier,
        parentIdentifier: nil,
        properties: ["fill": jsonValue]
    )
    var keynote = KeynoteDocument()
    do {
        try keynote.addPreset(preset)
    } catch {
        print("Error adding preset", error)
        return
    }

    var slide = SlideSchema()
    if slide.contents == nil {
        slide.contents = []
    }
    let shape = ShapeSchema(
        aspectRatioLocked: nil,
        caption: nil,
        description: nil,
        fill: nil,
        geometry: GeometrySchema(
            width: 200,
            height: 200,
            x: 160,
            y: 400,
            angle: -30
        ),
        head: nil,
        identifier: nil,
        layoutProperties: nil,
        opacity: 0.8,
        paragraphProperties: nil,
        path: nil,
        presetIdentifier: presetIdentifier,
        reflection: nil,
        shadow: nil,
        stroke: nil,
        tail: nil,
        text: nil,
        title: nil,
        titleIsPositionedOnTop: nil,
        typeIdentifier: .comAppleAppsContentLanguageShape,
        version: nil
    )

    slide.contents?.append(
        SlideObjectSchema(
            instructionalText: nil,
            isLocked: false,
            object: CanvasObjectSchema(
                audio: nil,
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
            ),
            placeholderInfo: nil,
            presetIdentifier: nil,
            sourceKind: nil,
            typeIdentifier: .comAppleAppsContentLanguageSlideObject,
            version: nil
        )
    )

    if keynote.slides.isEmpty {
        keynote.slides.append(slide)
    } else {
        keynote.slides[0] = slide
    }

    save(keynote)
}

withTextShapeData()
