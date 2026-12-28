import Foundation

enum V2LError: LocalizedError {
    case noVideoTrack
    case frameExtractionFailed
    case heicWriteFailed
    case movExportFailed(String)
    case photosAuthorizationDenied
    case photosImportFailed(String)
    case exportFailed(String)
    case validationFailed(String)
    case invalidVideoFile
    case unsupportedVideoEncoding
    case analysisError(String)

    var errorDescription: String? {
        switch self {
        case .noVideoTrack:
            return String(localized: "The selected file does not contain a video track.")
        case .frameExtractionFailed:
            return String(localized: "Failed to extract a frame from the video.")
        case .heicWriteFailed:
            return String(localized: "Failed to write the HEIC image file.")
        case .movExportFailed(let detail):
            return String(localized: "Failed to export the MOV video: \(detail)")
        case .photosAuthorizationDenied:
            return String(localized: "Photos library access was denied. Please grant permission in System Settings > Privacy & Security > Photos.")
        case .photosImportFailed(let detail):
            return String(localized: "Failed to import Live Photo to Photos library: \(detail)")
        case .exportFailed(let detail):
            return String(localized: "Failed to export the Live Photo pair: \(detail)")
        case .validationFailed(let detail):
            return String(localized: "The generated Live Photo is invalid: \(detail)")
        case .invalidVideoFile:
            return String(localized: "The selected file is not a valid video.")
        case .unsupportedVideoEncoding:
            return String(localized: "This video uses a format or codec that AVFoundation cannot decode.")
        case .analysisError(let detail):
            return String(localized: "Failed to analyze video: \(detail)")
        }
    }
}
