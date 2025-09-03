//
//  ContentView.swift
//  RockPaperScissorsApp
//
//  Created by BÙI TIẾN DŨNG on 13/6/24.
//

import SwiftUI

struct ContentView: View {
    
    
    let items = ["Rock", "Paper", "Scissors"]
    let totalNumberOfGamePlay = 3
    
    @State private var playerWinNumber = 0
    @State private var playerLossNumber = 0
    @State private var currentGamePlayNumber = 0
    
    @State private var playerChoose = ""
    @State private var computerChoose = ""
    
    @State private var showingResult = false
    
    @State private var resOfAGameTurn = -2
    
    var body: some View {
        NavigationStack{
            ZStack{
                // Background
                Color(.init(red: 1.00, green: 0.89, blue: 0.43, alpha: 0.8))
                    .ignoresSafeArea()
                
                VStack{
                    Spacer()
                    
                    //Computer
                    VStack{
                        Text("Computer")
                            .bold()
                        VStack{
                            Image(computerChoose.isEmpty ? "default_img" : computerChoose)
                                .resizable()
                                .frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 100)
                            
                        }
                        .padding()
                        .background(.white)
                        
                    }
                    
                    Spacer()
                    VStack{
                        
                        Text(resOfAGameTurn == -2 ? "Fight!" : (
                            resOfAGameTurn == 0 ? "Draw!" : (
                                resOfAGameTurn == 1 ? "You win!" : "Computer win!"
                            )
                        ))
                        .font(.title).fontWeight(.heavy)
                        .frame(maxWidth: .infinity, maxHeight: 50)
                        .background(.yellow)
                        
                        Text("Game turn: \(currentGamePlayNumber) / \(totalNumberOfGamePlay)")
                    }
                    Spacer()
                    
                    //Player
                    VStack{
                        VStack{
                            Image(playerChoose.isEmpty ? "default_img" : playerChoose)
                                .resizable()
                                .frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 100)
                            
                        }
                        .padding()
                        .background(.white)
                        
                        
                        Text("Player")
                            .bold()
                        
                    }
                    
                    Spacer()
                    // Player chooses
                    VStack{
                        Text("Your score: \(playerWinNumber - playerLossNumber)")
                            .font(.title2)
                            .fontWeight(.regular)
                        
                        
                        HStack{
                            ForEach(items, id: \.self){item in
                                Button{
                                    
                                    // logic in a function define below
                                    handlePlayerChooseItem(item: item)
                                    
                                }label: {
                                    VStack{
                                        Image(item.lowercased())
                                            .resizable()
                                            .frame(width: /*@START_MENU_TOKEN@*/100/*@END_MENU_TOKEN@*/, height: 100)
                                        
                                        Text(item)
                                    }
                                }
                            }
                        }
                    }
                    
                    
                    Spacer()
                    
                }
                
                
            }
            
            .alert("Finish", isPresented: $showingResult){
                Button("New game"){
                    startANewGamePlay()
                }
            } message: {
                VStack{
                    Text("""
                        Your score: \(playerWinNumber - playerLossNumber)
                        Win: \(playerWinNumber)
                        Loss: \(playerLossNumber)
                        Draw: \(totalNumberOfGamePlay - playerWinNumber - playerLossNumber)
                        """)
                }
                
            }
            
            .navigationTitle("Rock-Paper-Scissors")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    func handlePlayerChooseItem(item: String) -> Void {
        playerChoose = item.lowercased()
        computerChoose = items[Int.random(in: 0..<3)].lowercased()
        
        resOfAGameTurn = calculateForPlayerAtAGameTurn()
        
        if resOfAGameTurn == 1 {
            playerWinNumber += 1
            
        }else if resOfAGameTurn == -1{
            playerLossNumber += 1
        }
        
        currentGamePlayNumber += 1
        
        if currentGamePlayNumber == totalNumberOfGamePlay {
            showingResult = true
        }
    }
    
    
    func calculateForPlayerAtAGameTurn() -> Int {
        
        if playerChoose.isEmpty || computerChoose.isEmpty {
            return -2
        }
        
        if playerChoose == computerChoose {
            return 0
            
        }else{
            switch playerChoose {
            case "rock":
                if computerChoose == "paper" {
                    return -1
                }else if computerChoose == "scissors" {
                    return 1
                }
                
            case "paper":
                if computerChoose == "scissors" {
                    return -1
                }else if computerChoose == "rock" {
                    return 1
                }
                
            case "scissors":
                if computerChoose == "rock" {
                    return -1
                }else if computerChoose == "paper" {
                    return 1
                }
                
            default:
                return -2
            }
        }
        
        return -2
    }
    
    
    func startANewGamePlay() -> Void {
        playerChoose = ""
        computerChoose = ""
        resOfAGameTurn = -2
        currentGamePlayNumber = 0
        playerWinNumber = 0
        playerLossNumber = 0
    }
}

#Preview {
    ContentView()
}
