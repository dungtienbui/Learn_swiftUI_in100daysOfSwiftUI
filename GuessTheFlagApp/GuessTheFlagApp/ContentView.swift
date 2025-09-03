//
//  ContentView.swift
//  GuessTheFlagApp
//
//  Created by BÙI TIẾN DŨNG on 10/6/24.
//

import SwiftUI

struct FlagImage: View {
    let flag: String
    
    var body: some View {
        Image(flag)
            .clipShape(.capsule)
            .shadow(radius: 100)
            
    }
}

struct MyTitleStyle: ViewModifier{
    func body(content: Content) -> some View {
        content
            .font(.largeTitle.bold())
            .foregroundStyle(.white)
    }
}

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    
    let totalGuesses = 3
    
    @State private var numberOfGuessing = 0
    @State private var numberOfCorrectAnswers = 0
    
    @State private var showingScore = false
    @State private var showingFinal = false
    @State private var scoreTitle = ""
    @State private var scoreMessage = ""
    
    
    let labels : [String: String] = [
        "Estonia": "Three horizontal stripes: blue on top, black in the middle, and white at the bottom.",
        "France": "Three vertical stripes: blue on the left, white in the center, and red on the right.",
        "Germany": "Three horizontal stripes: black on top, red in the middle, and gold on the bottom.",
        "Ireland": "Three vertical stripes: green on the left, white in the center, and orange on the right.",
        "Italy": "Three vertical stripes: green on the left, white in the center, and red on the right.",
        "Nigeria": "Three vertical stripes: green, white, green.",
        "Poland": "Two horizontal stripes: white on top and red on the bottom.",
        "Spain": "Three horizontal stripes: red on top and bottom with a wider yellow stripe in the middle that includes a crest.",
        "UK": "A complex design with overlapping red and white crosses on a blue background.",
        "Ukraine": "Two horizontal stripes: blue on top and yellow on the bottom.",
        "US": "Thirteen red and white horizontal stripes with a blue rectangle in the top left containing white stars."
    ]
    
    @State private var hasSpoken = false
    
    var body: some View {
        ZStack{
            RadialGradient(stops: [
                .init(color: Color(red: 0.10, green: 0.75, blue: 0.90), location: 0.3),
                .init(color: Color(red: 0.95, green: 0.5, blue: 0.15), location: 0.3)
            ], center: .top, startRadius: 200, endRadius: 700)
            .ignoresSafeArea()
            
            VStack{
                Spacer()
                Text("Guess the flag")
                    .modifier(MyTitleStyle())
                    .accessibilityLabel("Guess the flag game!")
                    .accessibilityHint("Rule of the game: Tap the flag of the country whose name is read out loud. One point for each correct answer. You have 3 tries in a questionnaire. Good luck!")
                    .accessibilityHidden(hasSpoken)
                
                VStack(spacing: 25){
                    VStack{
                        Text("Tap the flag of")
                            .foregroundStyle(.secondary)
                            .font(.subheadline.weight(.heavy))
                        
                        Text(countries[correctAnswer])
                            .font(.largeTitle.weight(.semibold))
                        
                    }
                    .accessibilityElement()
                    .accessibilityLabel("Find the flag of")
                    .accessibilityValue(String(countries[correctAnswer]))
                    
                    ForEach(0..<3){ number in
                        Button{
                            flagTapped(number)
                            
                        } label: {
                            FlagImage(flag: countries[number])
                        }
                        .accessibilityRemoveTraits(.isButton)
                        .accessibilityLabel("This's the flag with:")
                        .accessibilityValue(labels[countries[number], default: "Unknown flag"])
                        
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Text("Question: \(numberOfGuessing + 1) / \(totalGuesses)")
                    .foregroundStyle(.primary)
                    .font(.headline.weight(.semibold))
                    .accessibilityLabel("You are in \(numberOfGuessing + 1) question of \(totalGuesses) total.")
                
                Spacer()
                Spacer()
                
                VStack{
                    
                    Text("Your score: \(numberOfCorrectAnswers)")
                        .modifier(MyTitleStyle())
                        .accessibilityLabel("Your score:")
                        .accessibilityValue(String(numberOfCorrectAnswers))
                }
                Spacer()
                
            }
            .padding()
            
            .alert(scoreTitle, isPresented: $showingScore){
                let btnName: String;
                let action: ()->Void;
                if numberOfGuessing == totalGuesses {
                    btnName = "Finish"
                    action = {showingFinal = true}
                }else{
                    btnName = "Continue"
                   action = askQuestion
                }
                
                return Button(btnName, action: action)
            } message: {
                Text(scoreMessage)
            }
            
            
            .alert("FINAL SCORE", isPresented: $showingFinal){
                Button("New game", action: reSet)
            } message: {
                Text("Your score:\n\(numberOfCorrectAnswers) correct / \(totalGuesses) total")
                    .accessibilityLabel("Your final score is \(numberOfCorrectAnswers) correct on \(totalGuesses) total")
            }
            
        }
    }
    
    func flagTapped(_ number: Int) -> Void {
        if number == correctAnswer {
            numberOfCorrectAnswers += 1
            scoreTitle = "Correct!"
            scoreMessage = "You get +1 point"
            
        }else{
            scoreTitle = "Wrong! Not correct..."
            
//            let strNum: String
//            switch correctAnswer {
//            case 0:
//                strNum = "First"
//            case 1:
//                strNum = "Second"
//            case 2:
//                strNum = "Third"
//            default:
//                strNum = ""
//            }
            scoreMessage = "This's the flag of \(countries[number])"
        }
        
        numberOfGuessing += 1
        showingScore = true
        
        if hasSpoken == false {
            hasSpoken = true
        }
    }
    
    func askQuestion() -> Void {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func reSet() -> Void {
        numberOfGuessing = 0
        numberOfCorrectAnswers = 0
        askQuestion()
    }
}

//#Preview {
//    ContentView()
//}
