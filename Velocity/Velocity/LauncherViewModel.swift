import SwiftUI
import Combine

class LauncherViewModel: ObservableObject {
    @Published var savedApps: [VelocityAppItem] = [] {
        didSet { saveToDisk() }
    }
    
    @Published var searchResults: [VelocityAppItem] = []
    @Published var searchText: String = ""
    @Published var isShowingSearch = false
    @Published var isEditMode = false
    
    // This will hold all found apps so we don't have to re-scan the disk
    private var allFoundApps: [VelocityAppItem] = []
    private let indexer = AppIndexer()

    init() {
        loadFromDisk()
        
        indexer.onAppsFound = { [weak self] apps in
            DispatchQueue.main.async {
                self?.allFoundApps = apps
                // Initial populate
                self?.searchResults = apps.sorted { $0.name < $1.name }
            }
        }
        indexer.startScanning()
    }

    // A thread-safe way to get filtered results for the UI
    var filteredResults: [VelocityAppItem] {
        let query = searchText.lowercased().trimmingCharacters(in: .whitespaces)
        if query.isEmpty {
            return allFoundApps.sorted { $0.name < $1.name }
        }
        return allFoundApps.filter { $0.name.lowercased().contains(query) }
            .sorted { $0.name < $1.name }
    }

    func addToVault(_ app: VelocityAppItem) {
        // Use an ID check to prevent duplicates
        if !savedApps.contains(where: { $0.path == app.path }) {
            savedApps.append(app)
        }
        withAnimation {
            isShowingSearch = false
            searchText = ""
        }
    }

    func launch(_ app: VelocityAppItem) {
        NSWorkspace.shared.open(URL(fileURLWithPath: app.path))
    }

    func deleteApp(_ app: VelocityAppItem) {
        savedApps.removeAll { $0.id == app.id }
    }

    private func saveToDisk() {
        if let encoded = try? JSONEncoder().encode(savedApps) {
            UserDefaults.standard.set(encoded, forKey: "VelocityVault")
        }
    }

    private func loadFromDisk() {
        if let data = UserDefaults.standard.data(forKey: "VelocityVault"),
           let decoded = try? JSONDecoder().decode([VelocityAppItem].self, from: data) {
            self.savedApps = decoded
        }
    }
}
