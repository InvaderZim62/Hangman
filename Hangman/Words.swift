//
//  Words.swift
//  FindAWord
//
//  Created by Phil Stern on 8/26/26.
//
//  Obtained common words from: https://web.stanford.edu/class/cs193p/common.words
//  Contains 2118 words, made up of...
//    175 3-letter words
//    537 4-letter words
//    689 5-letter words
//    717 6-letter words
//
//  Added double-quotes around words and comma at end:
//    open terminal window
//    enter: sed -E 's/[^[:space:]]+/"&",/g' input.txt > output.txt
//

import UIKit

class Words {
    
    private var words = Dictionary<Int, Set<String>>()

    init() {
        Task {
            var _words = [Int:Set<String>]()
            if let url = Bundle.main.url(forResource: "common_words", withExtension: "json") {
                do  {
                    let data = try Data(contentsOf: url)
                    let jsonResult = try JSONDecoder().decode(Array<String>.self, from: data)
                    jsonResult.forEach { word in
                        _words[word.count, default: []].insert(word.uppercased())
                    }
                    words = _words
                } catch {
                    print("Error reading common_words.json: \(error)")
                }
            }
        }
    }

    func random(length: Int) -> String? {
        let word = words[length]?.randomElement()
        if word == nil {
            print("Words could not find a random word of length \(length)")
        }
        return word
    }
}
