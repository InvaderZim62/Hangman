//
//  Hangman.swift
//  Hangman
//
//  Created by Phil Stern on 11/23/26.
//

import Foundation

struct Hangman {
    
    private var hiddenWord = [Character]() {
        didSet {
            print(hiddenWord)
            exposedWord = Array(repeating: " ", count: hiddenWord.count)
        }
    }
    var exposedWord = [Character]()
    var numberOfWrongGuesses = 0
    
    mutating func setHiddenWord(to word: String) {
        hiddenWord = Array(word)
    }
    
    mutating func guessLetter(_ letter: Character) {
        let matchingIndices = hiddenWord.allIndices(of: letter)
        if matchingIndices.isEmpty {
            numberOfWrongGuesses += 1
        } else {
            matchingIndices.forEach { exposedWord[$0] = letter }
        }
    }
}

extension Array where Element: Equatable {
    // usage: [1, 2, 3, 1, 0].allIndices(of: 1)  // = [0, 3]
    func allIndices(of target: Element) -> [Int] {
        self.enumerated().filter { $0.element == target }.map { $0.offset }
    }
}
