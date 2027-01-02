/*

 SwiftTaggerID3_ComplexTypesFrame_Tests.swift
 SwiftTaggerID3

 Copyright ©2020 Nolaine Crusher. All rights reserved.

 */

import XCTest
@testable import SwiftTaggerID3


class SwiftTaggerID3_ComplexTypesFrame_Tests: XCTestCase {
    
    func testPresetOptionsReadingV24() throws {
        let tag = tagV24
        XCTAssertNil(tag.fileType.fileType)
        XCTAssertNil(tag.fileType.fileTypeRefinement)
        XCTAssertEqual(tag.fileType.additionalInformation, "File Type")
        XCTAssertEqual(tag.genre.genreCategory, .Audiobook)
        XCTAssertEqual(tag.genre.genre, "Genre Type")
        XCTAssertNil(tag.mediaType.mediaType)
        XCTAssertNil(tag.mediaType.mediaTypeRefinement)
        XCTAssertEqual(tag.mediaType.additionalInformation, "Media Type")
    }
    
    func testPresetOptionsReadingV23() throws {
        let tag = tagV23
        XCTAssertNil(tag.fileType.fileType)
        XCTAssertNil(tag.fileType.fileTypeRefinement)
        XCTAssertEqual(tag.fileType.additionalInformation, "File Type")
        XCTAssertEqual(tag.genre.genreCategory, .Audiobook)
        XCTAssertEqual(tag.genre.genre, "Genre Type")
        XCTAssertNil(tag.mediaType.mediaType)
        XCTAssertNil(tag.mediaType.mediaTypeRefinement)
        XCTAssertEqual(tag.mediaType.additionalInformation, "Media Type")
    }
    
    func testPresetOptionsReadingV22() throws {
        let tag = tagV22
        XCTAssertNil(tag.fileType.fileType)
        XCTAssertNil(tag.fileType.fileTypeRefinement)
        XCTAssertEqual(tag.fileType.additionalInformation, "File Type")
        XCTAssertEqual(tag.genre.genreCategory, .Audiobook)
        XCTAssertEqual(tag.genre.genre, "Genre Type")
        XCTAssertNil(tag.mediaType.mediaType)
        XCTAssertNil(tag.mediaType.mediaTypeRefinement)
        XCTAssertEqual(tag.mediaType.additionalInformation, "Media Type")
    }
    
    
    func testPresetOptionsWriting() throws {
        var tag = tagNoMeta
        
        tag.genre.genreCategory = .Blues
        tag.genre.genre = "Blues Refinement"
        
        tag.mediaType.mediaType = .otherDigital
        tag.mediaType.mediaTypeRefinement = .analogTransfer
        tag.mediaType.additionalInformation = "Additional Information"
        
        tag.fileType.fileType = .MPG
        tag.fileType.fileTypeRefinement = .mpegLayerIII
        tag.fileType.additionalInformation = "Additional Information"
        
        let outputUrl = tempOutputDirectory
        XCTAssertNoThrow(try mp3NoMeta.write(tag: &tag, version: .v2_4, outputLocation: outputUrl))
        
        let outputMp3 = try Mp3File(location: outputUrl)
        let output = try Tag(mp3File: outputMp3)
        
        XCTAssertEqual(output.genre.genreCategory, .Blues)
        XCTAssertEqual(output.genre.genre, "Blues Refinement")
        
        XCTAssertEqual(output.mediaType.mediaType, .otherDigital)
        XCTAssertEqual(output.mediaType.mediaTypeRefinement, .analogTransfer)
        XCTAssertEqual(output.mediaType.additionalInformation, "Additional Information")
        
        XCTAssertEqual(output.fileType.fileType, .MPG)
        XCTAssertEqual(output.fileType.fileTypeRefinement, .mpegLayerIII)
        XCTAssertEqual(output.fileType.additionalInformation, "Additional Information")
    }
    
    func testPresetOptionsOverWriting() throws {
        var tag = tagV24
        
        tag.genre.genreCategory = .Blues
        tag.genre.genre = "Blues Refinement"
        
        tag.mediaType.mediaType = .otherDigital
        tag.mediaType.mediaTypeRefinement = .analogTransfer
        tag.mediaType.additionalInformation = "Additional Information"
        
        tag.fileType.fileType = .MPG
        tag.fileType.fileTypeRefinement = .mpegLayerIII
        tag.fileType.additionalInformation = "Additional Information"
        
        let outputUrl = tempOutputDirectory
        XCTAssertNoThrow(try mp3NoMeta.write(tag: &tag, version: .v2_4, outputLocation: outputUrl))
        
        let outputMp3 = try Mp3File(location: outputUrl)
        let output = try Tag(mp3File: outputMp3)
        
        XCTAssertEqual(output.genre.genreCategory, .Blues)
        XCTAssertEqual(output.genre.genre, "Blues Refinement")
        
        XCTAssertEqual(output.mediaType.mediaType, .otherDigital)
        XCTAssertEqual(output.mediaType.mediaTypeRefinement, .analogTransfer)
        XCTAssertEqual(output.mediaType.additionalInformation, "Additional Information")
        
        XCTAssertEqual(output.fileType.fileType, .MPG)
        XCTAssertEqual(output.fileType.fileTypeRefinement, .mpegLayerIII)
        XCTAssertEqual(output.fileType.additionalInformation, "Additional Information")
    }
    
    func testSetToNil() throws {
        var tag = tagV24
        
        tag.genre.genreCategory = nil
        tag.genre.genre = nil
        
        tag.mediaType.mediaType = nil
        tag.mediaType.mediaTypeRefinement = nil
        tag.mediaType.additionalInformation = nil
        
        tag.fileType.fileType = nil
        tag.fileType.fileTypeRefinement = nil
        tag.fileType.additionalInformation = nil
        
        XCTAssertNil(tag.frames.first(where: {$0.key == .genre}))
        XCTAssertNil(tag.frames.first(where: {$0.key == .mediaType}))
        XCTAssertNil(tag.frames.first(where: {$0.key == .fileType}))
        
        let outputUrl = tempOutputDirectory
        XCTAssertNoThrow(try mp3NoMeta.write(tag: &tag, version: .v2_4, outputLocation: outputUrl))
        
        let outputMp3 = try Mp3File(location: outputUrl)
        let output = try Tag(mp3File: outputMp3)
        
        XCTAssertNil(output.genre.genreCategory)
        XCTAssertNil(output.genre.genre)
        
        XCTAssertNil(output.mediaType.mediaType)
        XCTAssertNil(output.mediaType.mediaTypeRefinement)
        XCTAssertNil(output.mediaType.additionalInformation)
        
        XCTAssertNil(output.fileType.fileType)
        XCTAssertNil(output.fileType.fileTypeRefinement)
        XCTAssertNil(output.fileType.additionalInformation)
        
        XCTAssertNil(output.frames.first(where: {$0.key == .genre}))
        XCTAssertNil(output.frames.first(where: {$0.key == .mediaType}))
        XCTAssertNil(output.frames.first(where: {$0.key == .fileType}))
    }

    // MARK: - Unbalanced parentheses

    /// Decodes text the way a tag's genre frame is decoded when its file is read.
    private func genreContent(_ text: String, version: Version = .v2_3) throws -> [String] {
        let payload = Data([0]) + text.encodedISOLatin1
        let frame = try ComplexTypesFrame(identifier: .genre,
                                          version: version,
                                          size: payload.count,
                                          flags: version.defaultFlags,
                                          payload: payload)
        return frame.contentArray.filter { $0 != "" }
    }

    func testGenreEndingInOpenParen() throws {
        XCTAssertEqual(try genreContent("Rock ("), ["Rock ("])
        XCTAssertEqual(try genreContent("Rock (", version: .v2_2), ["Rock ("])
        XCTAssertEqual(try genreContent("Rock (("), ["Rock (("])
        XCTAssertEqual(try genreContent("("), ["("])
        XCTAssertEqual(try genreContent("(17)("), ["Rock"])
    }

    func testGenreWithSeveralDoubleParens() throws {
        XCTAssertEqual(try genreContent("A ((B) ((C)"), ["A ((B) ((C)"])
        XCTAssertEqual(try genreContent("(17)((I think)(0)((maybe)"),
                       ["Rock", "(I think)(0)((maybe)"])
    }

    func testGenreWithBalancedParens() throws {
        XCTAssertEqual(try genreContent("Rock"), ["Rock"])
        XCTAssertEqual(try genreContent("(17)"), ["Rock"])
        XCTAssertEqual(try genreContent("(17)Slow"), ["Rock", "Slow"])
        XCTAssertEqual(try genreContent("(17)((I think)"), ["Rock", "(I think)"])
    }

    /// Codes only count at the start. Anything after them is text, parentheses and all.
    func testGenreTextKeepsItsParens() throws {
        XCTAssertEqual(try genreContent("Rock (Live)"), ["Rock (Live)"])
        XCTAssertEqual(try genreContent("Rock (Live)", version: .v2_2), ["Rock (Live)"])
        XCTAssertEqual(try genreContent("Hits (80) Mix"), ["Hits (80) Mix"])
        XCTAssertEqual(try genreContent("(17)Rock (Live)"), ["Rock", "Rock (Live)"])
        XCTAssertEqual(try genreContent("(Live)"), ["(Live)"])
        XCTAssertEqual(try genreContent("(17"), ["(17"])
    }

    func testGenreReferences() throws {
        XCTAssertEqual(try genreContent("(17)(0)"), ["Rock", "Blues"])
        XCTAssertEqual(try genreContent("(RX)(CR)"), ["Remix", "Cover"])
        XCTAssertEqual(try genreContent("(Rock)"), ["Rock"])
    }

    /// Adding artwork rewrites the whole tag, so a genre has to come back out as it went in.
    func testRewritingAGenreKeepsIt() throws {
        func rewritten(_ text: String) throws -> String {
            let frame = ComplexTypesFrame(.genre, version: .v2_3, contentArray: try genreContent(text))
            XCTAssertEqual(frame.size, frame.contentData.count)
            return String(decoding: frame.contentData.dropFirst(), as: UTF8.self)
        }
        for text in ["Rock (Live)", "(17)Slow", "(17)(0)", "(17)((I think)", "(RX)", "(Live)", "((17)", "Rock"] {
            XCTAssertEqual(try rewritten(text), text)
        }
        // on its own, a genre is written by name
        XCTAssertEqual(try rewritten("(17)"), "Rock")
    }

    func testEveryGenreKeepsItsTextWhenWritten() throws {
        for genre in GenreType.allCases where genre != .none {
            for version in [Version.v2_2, .v2_3] {
                let frame = ComplexTypesFrame(.genre, version: version, contentArray: [genre.rawValue, "Text (Live)"])
                let text = String(decoding: frame.contentData.dropFirst(), as: UTF8.self)
                XCTAssertEqual(try genreContent(text, version: version), [genre.rawValue, "Text (Live)"])
            }
        }
    }

    func testMediaTypeKeepsItsCodeAndText() {
        XCTAssertEqual("(MC) with four channels".parseParentheticalString(), ["MC", " with four channels"])
        XCTAssertEqual("(VID/PAL)".parseParentheticalString(), ["VID/PAL"])
        XCTAssertEqual("Vinyl (12 inch)".parseParentheticalString(), ["Vinyl (12 inch)"])
    }
}
