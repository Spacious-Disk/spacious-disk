import Foundation

/// Finds the disks that the sidebar lists below the startup disk (ADR-0026).
enum Disks {
    struct Volume {
        let url: URL
        let isLocal: Bool
        let isVisible: Bool
        let isReadOnly: Bool
    }

    /// The disks that are connected now.
    static func external() -> [Location] {
        let keys: [URLResourceKey] = [.volumeIsLocalKey, .volumeIsBrowsableKey, .volumeIsReadOnlyKey]
        let urls = FileManager.default.mountedVolumeURLs(includingResourceValuesForKeys: keys,
                                                         options: .skipHiddenVolumes) ?? []
        return locations(from: urls.compactMap { url in
            guard let v = try? url.resourceValues(forKeys: Set(keys)) else { return nil }
            return Volume(url: url, isLocal: v.volumeIsLocal ?? false, isVisible: v.volumeIsBrowsable ?? false,
                          isReadOnly: v.volumeIsReadOnly ?? true)
        })
    }

    /// Leaves out the disks where the user can't free space, such as installer images.
    static func locations(from volumes: [Volume]) -> [Location] {
        volumes
            .filter { $0.url.path != "/" && $0.isLocal && $0.isVisible && !$0.isReadOnly }
            .map { Location.custom(URL(fileURLWithPath: $0.url.path, isDirectory: true)) }
            .sorted { $0.title.localizedStandardCompare($1.title) == .orderedAscending }
    }

    /// The row that stands for a folder from the folder picker, or a new location.
    static func location(for url: URL, in disks: [Location]) -> Location {
        ([.startupDisk] + disks).first { $0.url.path == url.path } ?? .custom(url)
    }
}
