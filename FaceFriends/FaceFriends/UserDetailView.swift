//
//  UserDetailView.swift
//  FaceFriends
//
//  Created by BÙI TIẾN DŨNG on 9/6/25.
//

import SwiftUI

struct UserDetailView: View {
    var userId: String
    var users: [User]
    var user: User
    
    @State private var isNotInfoAvailable: Bool = false
    
    @Binding var path: NavigationPath
    
    init(userId: String, users: [User], path: Binding<NavigationPath> ) {
        self.userId = userId
        self.users = users
        self.user = users.first(where: { $0.id == userId }) ?? User.sampleNotInfoUser
        self._path = path
        
//        print("Render detail view for user \(userId)")
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .center) {
                VStack(alignment: .center) {
                    HStack{
                        Text(user.name)
                            .font(.title)
                        
                        Circle()
                            .fill(user.isActive ? .green : .red)
                            .frame(width: 10, height: 10)
                    }
                    
                    Text("Registered at: \(user.registered.formatted(date: .abbreviated, time: .omitted))")
                        .font(.caption)
                }
                
                Divider()
                    .padding()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Age: \(user.age)")
                        .font(.body)
                    
                    Text("Email: \(user.email)")
                        .font(.body)
                    
                    Text("Address: \(user.address)")
                        .font(.body)
                    
                    Text("Company: \(user.company)")
                        .font(.body)
                    
                    Text("Description: \(user.about)")
                        .font(.body)
                    
                    Text("Tags: \(user.tags.joined(separator: ", "))")
                        .font(.body)
                }
                
                Divider()
                    .padding()
                
                VStack(alignment: .leading) {
                    Text("Friends:")
                        .font(.body)
                    
                    ScrollView(.horizontal) {
                        HStack(spacing: 5) {
                            ForEach(user.friends, id: \.id){ friend in
                                Button {
                                    path.append(friend.id)
                                } label: {
                                    Text(friend.name)
                                        .padding()
                                        .overlay {
                                            Capsule()
                                                .strokeBorder(.gray)
                                        }
                                }
                                
                                
                            }
                        }
                    }
                }
                .padding(.bottom)
            }
            .padding(.horizontal)
        }
        .onAppear {
            DispatchQueue.main.async {
                if user.id == User.sampleNotInfoUser.id {
                    isNotInfoAvailable = true
                }
            }
        }
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
        .alert("Ooh!", isPresented: $isNotInfoAvailable) {
            Button("Go back", role: .cancel) {
                path.removeLast()
            }
        } message: {
            Text("Can't found the friend info.")
        }
        
    }
}

//#Preview {
//    UserDetailView()
//}
