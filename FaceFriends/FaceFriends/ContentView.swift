//
//  ContentView.swift
//  FaceFriends
//
//  Created by BÙI TIẾN DŨNG on 9/6/25.
//

import SwiftUI

struct ContentView: View {
    @State private var users: [User] = []
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            List(users, id: \.id) { user in
                NavigationLink(value: user.id) {
                    HStack(alignment: .center, spacing: 10) {
                        Circle()
                            .fill(user.isActive ? .green : .red)
                            .frame(width: 32, height: 32)
                        Text(user.name)
                            .font(.headline)
                            .foregroundStyle(.primary)
                    }
                    .padding(.vertical, 5)
//                    .onAppear {
//                        print("Render user: \(user.name)")
//                    }
                }
            }
            .navigationDestination(for: String.self) { id in
                UserDetailView(userId: id, users: users, path: $path)
            }
            .navigationTitle("Face friends")
        }
        .task {
            await loadUsers()
        }
    }
    
    func loadUsers() async -> Void {
        guard let url = URL(string: "https://www.hackingwithswift.com/samples/friendface.json") else {
            fatalError("Invalid URL")
        }
        
        if !users.isEmpty {
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            let usersParsing = try decoder.decode([User].self, from: data)
            
            
            if !usersParsing.isEmpty {
                users = usersParsing.sorted { $0.name < $1.name }
            }
            
        } catch {
            fatalError("Some error occurred: \(error.localizedDescription)")
        }
        
        
    }
}

//#Preview {
//    ContentView()
//}
