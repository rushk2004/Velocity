import Foundation
import AppKit

class AppIndexer: NSObject {
    private var query = NSMetadataQuery()
    // Update the callback to use VelocityAppItem
    var onAppsFound: (([VelocityAppItem]) -> Void)?

    func startScanning() {
        NotificationCenter.default.addObserver(self, selector: #selector(queryDidUpdate), name: .NSMetadataQueryDidFinishGathering, object: query)
        NotificationCenter.default.addObserver(self, selector: #selector(queryDidUpdate), name: .NSMetadataQueryDidUpdate, object: query)

        query.predicate = NSPredicate(format: "kMDItemContentType == 'com.apple.application-bundle'")
        query.searchScopes = [NSMetadataQueryLocalComputerScope]
        query.start()
    }

    @objc private func queryDidUpdate(notification: Notification) {
        let results = query.results as! [NSMetadataItem]
        let apps = results.compactMap { item -> VelocityAppItem? in
            guard let path = item.value(forAttribute: kMDItemPath as String) as? String,
                  let name = item.value(forAttribute: kMDItemDisplayName as String) as? String else { return nil }
            
            // Return the new type that the ViewModel expects
            return VelocityAppItem(name: name, path: path, category: "General")
        }
        onAppsFound?(apps)
    }
}
