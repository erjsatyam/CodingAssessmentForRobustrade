//
//  AppleReachability.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 04/01/26.
//

import Foundation
import Network

final class AppleReachability {
    
    // MARK: - Type propertys
    private var path: Network.NWPath?
    private let monitor = NWPathMonitor()
    private(set) var isConnected: Bool = false
    private let queue = DispatchQueue.global(qos: .background)
    private(set) var connectionType: NWInterface.InterfaceType?
    
    static let shared: AppleReachability = {
        let appleReachability = AppleReachability()
        return appleReachability
    }()
    
    private init() {}
    
    deinit {
        monitor.cancel()
    }
    
    // MARK: - Private helper methods
    private func monitorNetworkChanged() {
        monitor.pathUpdateHandler = { path in
            if self.path != path {
                self.setReachabilityPath(path: path)
            }
        }
    }
    
    private func setReachabilityPath(path: Network.NWPath) {
        self.isConnected = path.status == .satisfied
        self.connectionType = path.availableInterfaces
            .first(where: { path.usesInterfaceType($0.type) })?.type
        
        queue.asyncAfter(deadline: .now() + 0.2) {
            NotificationCenter.default.post(name: .reachabilityNetworkChanged, object: nil)
        }
    }
    
    // MARK: - Helper methods
    func startMonitoring() {
        monitorNetworkChanged()
        monitor.start(queue: queue)
    }
}
