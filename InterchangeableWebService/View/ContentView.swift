//
//  ContentView.swift
//  InterchangeableWebService
//
//  Created by Bilal AYDIN on 26.10.2025.
//

import SwiftUI

struct ContentView: View {
    
   @ObservedObject var userListViewModel = UserListViewModel()
    
    var body: some View {
        NavigationStack {
            
            List (userListViewModel.userList, id: \.id){ user in
                
                VStack {
                    Text(user.name)
                        .font(.title3)
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundColor(.black)
                    Text(user.username)
                    
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundColor(.green)
                    Text(user.email)
                    
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundColor(.blue)
                    
                }
            }.navigationTitle("InterchangeableService").font(.headline)
            
            .task {
                await userListViewModel.downloadUsers(url: "https://jsonplaceholder.typicode.com/users")
                print(userListViewModel.userList[0].name)
            }
            
            
        }
        
    }
}

#Preview {
    ContentView()
}
