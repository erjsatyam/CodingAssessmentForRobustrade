//
//  NotificationName+Extension.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 04/01/26.
//

import Foundation

extension Notification.Name {
    static let reachabilityNetworkChanged = Notification.Name("reachabilityNetworkChanged")
    static let reachabilityNoInternet = Notification.Name("reachabilityNoInternet")
}
