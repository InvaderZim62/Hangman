//
//  Hangman.swift
//  Hangman
//
//  Created by Phil Stern on 11/23/26.
//

import Foundation

enum GameStatus {
    case won
    case lost
    case inProgress
}

struct Hangman {
    
    var exposedWord = [Character]()
    var numberOfWrongGuesses = 0

    private var words = Words()
    private var hiddenWord = [Character]() {
        didSet {
            print(hiddenWord)
            exposedWord = Array(repeating: " ", count: hiddenWord.count)
        }
    }
    private var isGameWon: Bool {
        !exposedWord.contains(" ")
    }
    
    mutating func reset() {
        hiddenWord.removeAll()
        exposedWord.removeAll()
        numberOfWrongGuesses = 0
        setHiddenWord(to: words.random(length: Constant.numberOfLetters) ?? "ERROR")
    }
    
    mutating func guessLetter(_ letter: Character) -> GameStatus {
        let matchingIndices = hiddenWord.allIndices(of: letter)
        if matchingIndices.isEmpty {
            numberOfWrongGuesses += 1
            if numberOfWrongGuesses >= Constant.maxNumberOfBodyParts {
                return .lost
            }
        } else {
            matchingIndices.forEach { exposedWord[$0] = letter }
            if isGameWon {
                return .won
            }
        }
        return .inProgress
    }
    
    private mutating func setHiddenWord(to word: String) {
        hiddenWord = Array(word)
    }
}

extension Array where Element: Equatable {
    // usage: [1, 2, 3, 1, 0].allIndices(of: 1)  // = [0, 3]
    func allIndices(of target: Element) -> [Int] {
        self.enumerated().filter { $0.element == target }.map { $0.offset }
    }
}
