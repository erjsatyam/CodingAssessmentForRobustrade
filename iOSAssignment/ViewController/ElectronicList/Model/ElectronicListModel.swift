//
//  ElectronicListModel.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 03/01/26.
//

import Foundation

// MARK: - ElectronicListModel
struct ElectronicListModel: Codable {
    var data: [ElectronicList]
    var pagination: Pagination
}

// MARK: - ElectronicList
struct ElectronicList: Codable {
    let id: Int
    let title: String
    let price: Double
    let description, category, brand: String
    let stock: Int
    let image: String
    let specs: Specs
    let rating: Rating
}

// MARK: - Rating
struct Rating: Codable {
    let rate: Double
    let count: Int
}

// MARK: - Specs
struct Specs: Codable {
    let color, weight, storage, battery: String?
    let waterproof: Bool?
    let screen, ram, connection, capacity: String?
    let output: String?
}

// MARK: - Pagination
struct Pagination: Codable {
    var page, limit, total: Int
}
