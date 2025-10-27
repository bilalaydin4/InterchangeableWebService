//
//  NetworkService.swift
//  InterchangeableWebService
//
//  Created by Bilal AYDIN on 27.10.2025.
//

import Foundation

protocol NetworkService{
    func downloadUsers(resource: String) async throws -> [UserM]
    var type : String{ get }
}
