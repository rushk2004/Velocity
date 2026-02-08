import Foundation
import AppKit

struct VelocityAppItem: Identifiable, Codable, Equatable, Hashable {
    var id = UUID()
    let name: String
    let path: String
    var category: String
    
    var icon: NSImage {
        NSWorkspace.shared.icon(forFile: path)
    }
}
