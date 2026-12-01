import Foundation

final class ArchiveExtractor {
    static func stagePatchFile(from sourceURL: URL) throws -> URL {
        let fm = FileManager.default
        let docs = fm.urls(for: .documentDirectory, in: .userDomainMask).first!
        let stagingDir = docs.appendingPathComponent("Mthongiosvn_Staging", isDirectory: true)
        if !fm.fileExists(atPath: stagingDir.path) {
            try fm.createDirectory(at: stagingDir, withIntermediateDirectories: true)
        }
        let destURL = stagingDir.appendingPathComponent(sourceURL.lastPathComponent)
        if fm.fileExists(atPath: destURL.path) {
            try fm.removeItem(at: destURL)
        }
        let accessing = sourceURL.startAccessingSecurityScopedResource()
        defer { if accessing { sourceURL.stopAccessingSecurityScopedResource() } }
        try fm.copyItem(at: sourceURL, to: destURL)
        return destURL
    }
}
