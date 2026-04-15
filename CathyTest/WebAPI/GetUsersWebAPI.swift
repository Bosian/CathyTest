//
//  GetUsersWebAPI.swift
//  CathyTest
//
//  Created by 劉柏賢 on 2026/4/15.
//

import Foundation

struct GetUserWebAPI {
    func send() async throws -> [GetUserModel] {
        let urlString: String = "https://jsonplaceholder.typicode.com/users"
        guard let url: URL = URL(string: urlString) else {
            throw NSError(domain: "error", code: -1)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let json: String = String(data: data, encoding: String.Encoding.utf8) ?? ""
        let model = try [GetUserModel](json: json)
        return model
    }
}


struct GetUserModel: Decodable {

    /// e.g. "Bret"
    @Default.EmptyString
    var username: String

    @Default<Optional.Nil>
    var address: Address?

    /// e.g. 1
    @Default.ZeroInt
    var id: Int

    @Default<Optional.Nil>
    var company: Company?

    /// e.g. "1-770-736-8031 x56442"
    @Default.EmptyString
    var phone: String

    /// e.g. "Sincere@april.biz"
    @Default.EmptyString
    var email: String

    /// e.g. "Leanne Graham"
    @Default.EmptyString
    var name: String

    /// e.g. "hildegard.org"
    @Default.EmptyString
    var website: String
}

extension GetUserModel {
    struct Address: Decodable {
        
        @Default<Optional.Nil>
        var geo: Geo?
        
        /// e.g. "Gwenborough"
        @Default.EmptyString
        var city: String
        
        /// e.g. "92998-3874"
        @Default.EmptyString
        var zipcode: String
        
        /// e.g. "Apt. 556"
        @Default.EmptyString
        var suite: String
        
        /// e.g. "Kulas Light"
        @Default.EmptyString
        var street: String
    }
    
    struct Geo: Decodable {
        
        /// e.g. "81.1496"
        @Default.EmptyString
        var lng: String
        
        /// e.g. "-37.3159"
        @Default.EmptyString
        var lat: String
    }
    
    struct Company: Decodable {
        
        /// e.g. "Multi-layered client-server neural-net"
        @Default.EmptyString
        var catchPhrase: String
        
        /// e.g. "harness real-time e-markets"
        @Default.EmptyString
        var bs: String
        
        /// e.g. "Romaguera-Crona"
        @Default.EmptyString
        var name: String
    }
}
