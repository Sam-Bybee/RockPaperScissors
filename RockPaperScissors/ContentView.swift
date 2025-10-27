//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Student on 10/22/25.
//

import SwiftUI

enum Move: String, CaseIterable {
    case rock = "🪨"
    case paper = "📄"
    case scissors = "✂️"
}

struct ContentView: View {
    
    @State private var computerMove = Move.allCases.first!
    @State private var outcome = ""
    
    @State private var wins = 0
    @State private var round = 0
    
    @State private var showResult = false
    @State private var revealComputer = false
    
    var body: some View {
        GeometryReader { geo in
            VStack {
                
                VStack {
                    if revealComputer {
                        Text(computerMove.rawValue)
                            .font(.system(size: 100))
                    } else {
                        Text("🤖 Opponent 🤖")
                            .font(.system(size: 50))
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                }
                .frame(height: geo.size.height / 2)
                
                VStack {
                    Text("Make Your Choice:")
                        .padding()
                    
                    Text("Wins: \(wins)")
                    Text("Round: \(round)")
                        .padding(.bottom)
                    
                VStack(spacing: 15) {
                        ForEach(Move.allCases, id: \.self) { move in
                            Button {
                                play(move)
                            } label: {
                                Text(move.rawValue)
                                    .font(.system(size: 60))
                                    .frame(width: 100, height: 100)
                                    .background(Color.blue.opacity(0.2))
                                    .clipShape(Circle())
                            }
                        }
                    }
                }
                .frame(height: geo.size.height / 2)
            }
            .alert("You \(outcome)!", isPresented: $showResult) {
                Button("Play again!", role: .cancel) {
                    revealComputer = false
                }
            }
        }
    }
    
    func play(_ playerMove: Move) {
        round += 1
        computerMove = Move.allCases.randomElement()!
        revealComputer = true
        
        switch (playerMove, computerMove) {
        case let (a, b) where a == b:
            outcome = "Draw"
        case (.rock, .scissors), (.scissors, .paper), (.paper, .rock):
            outcome = "Win"
            wins += 1
        default:
            outcome = "Lose"
        }
        showResult = true
    }
}

#Preview {
    ContentView()
}

