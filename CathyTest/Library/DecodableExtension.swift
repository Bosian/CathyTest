//
//  DecodableExtension.swift
//  CathyTest
//
//  Created by 劉柏賢 on 2026/4/15.
//

import Foundation

extension Decodable {
    init(json: String) throws {
        guard let data = json.data(using: .utf8) else {
            throw DecodingError.dataCorrupted(.init(codingPath: [], debugDescription: "Invalid UTF8"))
        }
        self = try JSONDecoder().decode(Self.self, from: data)
    }
}
