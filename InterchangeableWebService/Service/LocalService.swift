//
//  LocalService.swift
//  InterchangeableWebService
//
//  Created by Bilal AYDIN on 27.10.2025.
//

import Foundation


class LocalService: NetworkService {
    var type: String = "LocalService"
    
    
    func downloadUsers(resource: String) async throws -> [UserM] {
        
        guard let path = Bundle.main.path(forResource: resource, ofType: "json") else {
            fatalError("Resource not found..!!")
        }
        
        let data = try  Data(contentsOf: URL(filePath: path))
        
        let userModel = try JSONDecoder().decode([UserM].self, from: data)
        
        return userModel
    }
}
