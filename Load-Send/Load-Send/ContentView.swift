//
//  ContentView.swift
//  Load-Send
//
//  Created by BÙI TIẾN DŨNG on 23/3/25.
//

import SwiftUI

struct Response: Codable {
    var results: [Result]
}

struct Result: Codable {
    var trackId: Int
    var trackName: String
    var collectionName: String
}

struct ContentView: View {
    @State private var results = [Result]()
    
    @State private var name: String = ""
    @State private var email: String = ""
    
    private var isDisableSubmitButton: Bool {
        return name.count < 5 || email.count < 5
    }

    var body: some View {
        NavigationStack {
            AsyncImage(url: URL(string: "https://hws.dev/img/logo.png")) {
                phase in
                if let image = phase.image {
                    image
                        .resizable()
                        .scaledToFit()
                } else if phase.error != nil {
                    Text("There was an error loading the image")
                } else {
                    ProgressView()
                }
            }
            .frame(width: 80, height: 80)
            
            Form {
                Section {
                    TextField("Name", text: $name)
                    TextField("Email", text: $email)
                }
                
                Section {
                    Button("Submit", action: {
                        print("Submitted")
                    })
                    .disabled(self.isDisableSubmitButton)
                }
            }

            VStack(alignment: .leading) {
                Text("Your songs:")
                    .font(.title)

                List(results, id: \.trackId) { item in
                    VStack(alignment: .leading) {
                        Text(item.trackName)
                            .font(.headline)
                        Text(item.collectionName)
                    }
                }
                .task {
                    await load()
                }
            }
            
            
            .navigationTitle("Songs")
        }

    }

    func load() async {
        guard
            let url = URL(
                string:
                    "https://itunes.apple.com/search?term=taylor+swift&entity=song"
            )
        else {
            print("Invalid url")
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)

            if let decodedData = try? JSONDecoder().decode(
                Response.self, from: data)
            {
                self.results = decodedData.results
            }
        } catch {
            print("Invalid data")
        }
    }
}

#Preview {
    ContentView()
}
