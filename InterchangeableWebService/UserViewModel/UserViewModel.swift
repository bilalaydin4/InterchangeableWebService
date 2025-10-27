//
//  UserViewModel.swift
//  InterchangeableWebService
//
//  Created by Bilal AYDIN on 26.10.2025.
//

import Foundation
import Combine


class UserListViewModel : ObservableObject{
    
    
    
    @Published var userList = [UserViewModel]()
    
    //let webService = WebService()
    
    private var service: NetworkService
    
    init(service: NetworkService){
        self.service = service
    }
    
 
    
    func downloadUsers() async{
        
        
        var resource = ""
        
        if service.type == "LocalService"{
            resource = "users"
        }else {
            resource = Constans.Urls.userExtenion
        }
        
        do {
            let users = try await service.downloadUsers(resource: resource)
            self.userList = users.map(UserViewModel.init)
        }catch {
            print(error.localizedDescription)
        }
    }
}




struct UserViewModel: Identifiable {
    
    let user : UserM
    
    var id : Int {
        user.id
    }
    
    var name : String {
        user.name
    }
    
    var username : String {
        user.username
    }
    
    var email : String {
        user.email
    }
    
    
}
