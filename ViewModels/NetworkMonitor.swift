//
//  NetworkMonitor.swift
//  music
//
//  Created by Anel Torić on 14. 12. 2026.
//

import Network
import SwiftData
import Foundation
internal import Combine
final class NetworkMonitor: ObservableObject {
    @Published var isOnline = false
    @Published var isWiFi = false

    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitor")

    init() {
        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                self?.isOnline = path.status == .satisfied
                self?.isWiFi = path.usesInterfaceType(.wifi)
            }
        }
        monitor.start(queue: queue)
    }

    deinit {
        monitor.cancel()
    }
}
