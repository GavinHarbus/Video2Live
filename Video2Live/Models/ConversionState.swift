import Foundation

enum ConversionStage: Equatable {
    case preparing
    case extractingCover
    case encodingVideo
    case validating
    case saving

    var title: String {
        switch self {
        case .preparing:
            return String(localized: "Preparing…")
        case .extractingCover:
            return String(localized: "Extracting cover…")
        case .encodingVideo:
            return String(localized: "Encoding video…")
        case .validating:
            return String(localized: "Validating Live Photo…")
        case .saving:
            return String(localized: "Saving…")
        }
    }
}

enum ConversionFailureKind: Equatable {
    case analysis
    case photosPermission
    case conversion
}

enum ConversionState: Equatable {
    case idle
    case analyzing
    case ready
    case converting
    case completed
    case failed(kind: ConversionFailureKind, message: String)
}
