//
//  WebService.swift
//  InterchangeableWebService
//
//  Created by Bilal AYDIN on 26.10.2025.
//

import Foundation


enum NetworkError : Error {
    case invalidURL
    case invalidServerResponse
}


class WebService: NetworkService {
    var type: String = "WebService"
    
    
    func downloadUsers(resource: String) async throws -> [UserM] {
        
        guard let url = URL(string: resource) else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw NetworkError.invalidServerResponse
        }
        
        return try JSONDecoder().decode([UserM].self, from: data)
        
        
    }
}
