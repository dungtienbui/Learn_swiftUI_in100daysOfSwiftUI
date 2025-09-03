//
//  ContentView.swift
//  MultiplationTableGame
//
//  Created by BÙI TIẾN DŨNG on 7/3/25.
//

import SwiftUI

struct Question {
    let text: String
    let answer: Int
}

struct ContentView: View {
    @State private var selectedTable = 2
    @State private var questionCount = 5
    @State private var questions: [Question] = []
    @State private var currentQuestionIndex = 0
    @State private var userAnswer = ""
    @State private var score = 0
    @State private var gameActive = false
    
    let questionOptions = [5, 10, 20]
    
    var body: some View {
        NavigationView {
            VStack {
                if gameActive {
                    gameView
                } else {
                    settingsView
                }
            }
            .padding()
            .navigationTitle("Multiplication Game")
        }
    }
    
    var settingsView: some View {
        VStack {
            Text("Select Multiplication Table")
                .font(.headline)
            Stepper(value: $selectedTable, in: 2...12, step: 1) {
                Text("Up to \(selectedTable)")
            }
            .padding()
            
            Text("Select Number of Questions")
                .font(.headline)
            Picker("Questions", selection: $questionCount) {
                ForEach(questionOptions, id: \ .self) {
                    Text("\($0)")
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()
            
            Button("Start Game") {
                startGame()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
    }
    
    var gameView: some View {
        VStack {
            Text("Question \(currentQuestionIndex + 1) of \(questions.count)")
                .font(.headline)
            
            Text(questions[currentQuestionIndex].text)
                .font(.largeTitle)
                .padding()
            
            TextField("Enter your answer", text: $userAnswer)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.numberPad)
                .padding()
            
            Button("Submit") {
                checkAnswer()
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(8)
        }
    }
    
    func startGame() {
        questions = generateQuestions()
        currentQuestionIndex = 0
        score = 0
        gameActive = true
    }
    
    func generateQuestions() -> [Question] {
        var newQuestions: [Question] = []
        for _ in 1...questionCount {
            let num1 = Int.random(in: 1...selectedTable)
            let num2 = Int.random(in: 1...12)
            newQuestions.append(Question(text: "What is \(num1) x \(num2)?", answer: num1 * num2))
        }
        return newQuestions
    }
    
    func checkAnswer() {
        if let userIntAnswer = Int(userAnswer), userIntAnswer == questions[currentQuestionIndex].answer {
            score += 1
        }
        userAnswer = ""
        if currentQuestionIndex + 1 < questions.count {
            currentQuestionIndex += 1
        } else {
            endGame()
        }
    }
    
    func endGame() {
        gameActive = false
    }
}


#Preview {
    ContentView()
}
