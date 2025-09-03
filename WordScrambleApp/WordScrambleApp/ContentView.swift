//
//  ContentView.swift
//  WordScrambleApp
//
//  Created by BÙI TIẾN DŨNG on 15/6/24.
//

import SwiftUI

struct ContentView: View {
    
    @State private var usedWords = [String]()
    @State private var rootWord = "Hello"
    @State private var newWord = ""
        
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showingAlertWordError = false
    
    @State private var showingAlertNewGame = false
    
    var score: Int {
        var sc = 0
        for word in usedWords {
            sc = 10 + word.count
        }
        return sc
    }
    
    
    var body: some View {
                
        return NavigationStack{
            List{
                // User enter word
                Section("Finding some words"){
                    TextField("Enter word", text: $newWord)
                        .onSubmit() {
                            submitNewWord()
                        }
                }
                
                Section(content: {
                    Text("Your score is \(score)")
                }, header: {
                    Text("Score")
                }, footer: {
                    Text("A word get 10 points plus a number of points equal to the number of letters in the word.")
                })
                
                
                Section {
                    ForEach(usedWords, id: \.self){ word in
                        HStack{
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                    }
                } header: {
                    Text("Finded words")
                } footer: {
                    if usedWords.isEmpty {
                        Text("Your words entered will appear here.")
                    }else{
                        EmptyView()
                    }
                }
                

            }
            .alert(alertTitle, isPresented: $showingAlertWordError, actions: {}, message: {Text(alertMessage)})
            
            .alert("Start a new game", isPresented: $showingAlertNewGame, actions: {
                Button("OK",action: startGame)
                
                Button("Cancel", action: {})
                
            })
         
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled(true)
            .navigationTitle(rootWord)
            
            .toolbar(content: {
                Button("New Game", action: {showingAlertNewGame = true})
            })
            
            .onAppear(perform: startGame)
        }
    }
    
    
    func submitNewWord() -> Void {
        let answer = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard answer.count > 2 else {
            return
        }
        
        guard !(answer == rootWord) else{
            return
        }
        
        guard isPossible(word: answer) else{
            wordErrorAlert(alertTitle: "Word not possible", alertMessage: "You can't spell that word from '\(rootWord)'!")
            return
        }
        
        guard isOriginal(word: answer) else{
            wordErrorAlert(alertTitle: "Word used already", alertMessage: "Be more original")
            return
        }
        
        guard isReal(word: answer) else{
            wordErrorAlert(alertTitle: "Word not recognized", alertMessage: "You can't just make them up, you know!")
            return
        }
        
        
        usedWords.insert(answer, at: 0)
        
        newWord = ""
    }
    
    
    func startGame() -> Void {
        if let startWordsURL = Bundle.main.url(forResource: "start", withExtension: "txt"){
            
            if let startWords = try? String(contentsOf: startWordsURL){
                
                let allWords = startWords.components(separatedBy: "\n")
                
                rootWord = allWords.randomElement() ?? "thinking"
                
                return
            }
        }
        
        fatalError("Could not load start.txt from bundle.")
    }
    
    // if the word is original
    // word is exist in useWords -> false
    // else -> true
    func isOriginal(word: String) -> Bool {
        !usedWords.contains(word)
    }
    
    func isPossible(word: String) -> Bool {
        var tmpRootWord = rootWord
        
        for letter in newWord {
            if let pos = tmpRootWord.firstIndex(of: letter) {
                tmpRootWord.remove(at: pos)
            }else{
                return false
            }
        }
        
        return true
    }
    
    func isReal(word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
        return misspelledRange.location == NSNotFound
        
    }
    
    
    func wordErrorAlert(alertTitle: String, alertMessage: String) -> Void {
        self.alertTitle = alertTitle
        self.alertMessage = alertMessage
        self.showingAlertWordError = true
    }
    
    
}

#Preview {
    ContentView()
}
