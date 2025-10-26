//
//  UserModel.swift
//  InterchangeableWebService
//
//  Created by Bilal AYDIN on 26.10.2025.
//

import Foundation

struct UserM: Codable {
    let id: Int
    let name, username, email: String
    let address: Address
    let phone, website: String
    let company: Company
}

struct Address: Codable {
    let street, suite, city, zipcode: String
    let geo: Geo
}


struct Geo: Codable {
    let lat, lng: String
}


struct Company: Codable {
    let name, catchPhrase, bs: String
}

typealias Welcome = [UserM]
