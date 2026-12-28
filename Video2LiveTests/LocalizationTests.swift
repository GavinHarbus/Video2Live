import Foundation
import XCTest

final class LocalizationTests: XCTestCase {
    private let languages = ["en", "zh-Hans", "zh-Hant", "ja", "ko", "de", "fr"]

    func testAppBundleContainsAllSupportedLocalizations() throws {
        XCTAssertEqual(Bundle.main.developmentLocalization, "en")

        for language in languages {
            XCTAssertTrue(Bundle.main.localizations.contains(language), "Missing \(language) localization")
            let directory = try localizationDirectory(for: language)
            XCTAssertTrue(
                try directory.resourceValues(forKeys: [.isDirectoryKey]).isDirectory == true,
                "Missing \(language).lproj"
            )
        }
    }

    func testCatalogsMatchCompiledTables() throws {
        // Use the source catalogs to verify translation states, which are absent from compiled tables.
        let sourceDirectory = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("Video2Live", isDirectory: true)

        for table in ["Localizable", "InfoPlist"] {
            let sourceURL = sourceDirectory.appendingPathComponent("\(table).xcstrings")
            let catalog = try JSONDecoder().decode(Catalog.self, from: Data(contentsOf: sourceURL))
            XCTAssertEqual(catalog.sourceLanguage, "en", table)
            let translatableStrings = catalog.strings.filter { $0.value.shouldTranslate != false }
            XCTAssertFalse(translatableStrings.isEmpty, table)

            for language in languages {
                let compiled = try compiledStrings(table, language: language)
                let expectedKeys = Set(translatableStrings.keys)
                let compiledKeys = Set(compiled.keys)
                XCTAssertTrue(
                    expectedKeys.isSubset(of: compiledKeys),
                    "Missing compiled keys for \(table)/\(language): \(expectedKeys.subtracting(compiledKeys))"
                )
                XCTAssertTrue(
                    compiledKeys.isSubset(of: Set(catalog.strings.keys)),
                    "Unexpected compiled keys for \(table)/\(language): \(compiledKeys.subtracting(catalog.strings.keys))"
                )

                for (key, entry) in translatableStrings {
                    let context = "\(table)/\(language): \(key)"
                    guard let translation = entry.localizations?[language]?.stringUnit else {
                        XCTFail("Missing translation for \(context)")
                        continue
                    }

                    XCTAssertEqual(translation.state, "translated", context)
                    XCTAssertFalse(translation.value.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty, context)
                    XCTAssertEqual(compiled[key], translation.value, context)

                    let source = entry.localizations?["en"]?.stringUnit.value ?? key
                    XCTAssertEqual(formatArguments(in: translation.value), formatArguments(in: source), context)
                }
            }
        }
    }

    func testKeyUIStringsAndPhotosPermission() throws {
        let samples = [
            "zh-Hans": Sample(
                convert: "转换为实况照片", original: "原比例", permission: "需要“照片”访问权限",
                settingsPath: "系统设置 > 隐私与安全性 > 照片"
            ),
            "zh-Hant": Sample(
                convert: "轉換為原況照片", original: "原始比例", permission: "需要「照片」取用權限",
                settingsPath: "系統設定 > 隱私權與安全性 > 照片"
            ),
            "ja": Sample(
                convert: "Live Photoに変換", original: "オリジナル", permission: "「写真」へのアクセス許可が必要です",
                settingsPath: "システム設定 > プライバシーとセキュリティ > 写真"
            ),
            "ko": Sample(
                convert: "Live Photo로 변환", original: "원본", permission: "사진 접근 권한이 필요함",
                settingsPath: "시스템 설정 > 개인정보 보호 및 보안 > 사진"
            ),
            "de": Sample(
                convert: "In Live Photo umwandeln", original: "Original", permission: "Zugriff auf „Fotos“ erforderlich",
                settingsPath: "Systemeinstellungen > Datenschutz & Sicherheit > Fotos"
            ),
            "fr": Sample(
                convert: "Convertir en Live Photo", original: "Original", permission: "Autorisation d’accès à Photos requise",
                settingsPath: "Réglages Système > Confidentialité et sécurité > Photos"
            ),
        ]
        let deniedKey = "Photos library access was denied. Please grant permission in System Settings > Privacy & Security > Photos."

        for language in languages.dropFirst() {
            let sample = try XCTUnwrap(samples[language], language)
            let bundle = try XCTUnwrap(Bundle(url: localizationDirectory(for: language)), language)
            XCTAssertEqual(bundle.localizedString(forKey: "Convert to Live Photo", value: nil, table: nil), sample.convert, language)
            XCTAssertEqual(bundle.localizedString(forKey: "Original", value: nil, table: nil), sample.original, language)
            XCTAssertEqual(bundle.localizedString(forKey: "Photos permission required", value: nil, table: nil), sample.permission, language)
            XCTAssertTrue(bundle.localizedString(forKey: deniedKey, value: nil, table: nil).contains(sample.settingsPath), language)

            let info = try compiledStrings("InfoPlist", language: language)
            let usage = try XCTUnwrap(info["NSPhotoLibraryAddUsageDescription"], language)
            XCTAssertTrue(usage.contains("Video2LivePhoto"), language)
        }

        for key in ["CFBundleDisplayName", "CFBundleName"] {
            XCTAssertEqual(Bundle.main.object(forInfoDictionaryKey: key) as? String, "Video2LivePhoto", key)
        }
    }

    private func localizationDirectory(for language: String) throws -> URL {
        try XCTUnwrap(Bundle.main.resourceURL).appendingPathComponent("\(language).lproj", isDirectory: true)
    }

    private func compiledStrings(_ table: String, language: String) throws -> [String: String] {
        let url = try localizationDirectory(for: language).appendingPathComponent("\(table).strings")
        let contents = try PropertyListSerialization.propertyList(from: Data(contentsOf: url), format: nil)
        return try XCTUnwrap(contents as? [String: String], url.path)
    }

    private static let formatSpecifier = try! NSRegularExpression(
        pattern: #"%(?:%|(?:(\d+)\$)?[-+#0 ']*\d*(?:\.\d+)?((?:hh|ll|[hlLjztq])?[@diouxXfFeEgGaAcCsSp]))"#
    )

    private func formatArguments(in text: String) -> [Int: [String]] {
        let string = text as NSString
        let specifiers = Self.formatSpecifier.matches(in: text, range: NSRange(location: 0, length: string.length))
        var arguments: [Int: [String]] = [:]
        var nextPosition = 1

        for specifier in specifiers where string.substring(with: specifier.range) != "%%" {
            let positionRange = specifier.range(at: 1)
            let position: Int
            if positionRange.location == NSNotFound {
                position = nextPosition
                nextPosition += 1
            } else {
                position = Int(string.substring(with: positionRange)) ?? 0
            }
            arguments[position, default: []].append(string.substring(with: specifier.range(at: 2)))
        }

        return arguments.mapValues { $0.sorted() }
    }

    private struct Catalog: Decodable {
        let sourceLanguage: String
        let strings: [String: Entry]

        struct Entry: Decodable {
            let localizations: [String: Localization]?
            let shouldTranslate: Bool?
        }

        struct Localization: Decodable {
            let stringUnit: StringUnit
        }

        struct StringUnit: Decodable {
            let state: String
            let value: String
        }
    }

    private struct Sample {
        let convert: String
        let original: String
        let permission: String
        let settingsPath: String
    }
}
