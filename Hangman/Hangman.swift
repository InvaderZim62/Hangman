//
//  Hangman.swift
//  Hangman
//
//  Created by Phil Stern on 11/23/26.
//
//  This is the model (game logic).
//

import Foundation

enum GameStatus {
    case won
    case lost
    case inProgress
}

struct Hangman {
    
    var exposedWord = [Character]()  // letters and spaces
    var numberOfWrongGuesses = 0
    var gameStatus = GameStatus.inProgress
    var missedLetterIndexes = [Int]()

    // settings
    var numberOfLetters = 6  // note: ViewController calls hangman.reset, if settings change
    var maxNumberOfBodyParts = 6
    
    var guessesRemaining: Int {
        maxNumberOfBodyParts - numberOfWrongGuesses
    }

    private var words = Words()  // read in all words during init
    private var hiddenWord = [Character]() {
        didSet {
            print(hiddenWord)
            exposedWord = Array(repeating: " ", count: hiddenWord.count)
        }
    }
    private var isGameWon: Bool {
        !exposedWord.contains(" ")
    }
    
    mutating func guessLetter(_ letter: Character) {
        let matchingIndices = hiddenWord.allIndices(of: letter)
        if matchingIndices.isEmpty {
            numberOfWrongGuesses += 1
            if numberOfWrongGuesses >= maxNumberOfBodyParts {
                gameStatus = .lost
                missedLetterIndexes = exposedWord.allIndices(of: " ")
                exposedWord = hiddenWord  // show answer
            }
        } else {
            matchingIndices.forEach { exposedWord[$0] = letter }
            if isGameWon {
                gameStatus = .won
            }
        }
    }
    
    mutating func reset() {
        hiddenWord.removeAll()
        exposedWord.removeAll()
        missedLetterIndexes.removeAll()
        numberOfWrongGuesses = 0
        gameStatus = .inProgress
        setHiddenWord(to: words.random(length: numberOfLetters) ?? "ERROR")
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
