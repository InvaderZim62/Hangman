//
//  Words.swift
//  FindAWord
//
//  Created by Phil Stern on 8/26/26.
//
//  Obtained 2118 common words from:
//  https://web.stanford.edu/class/cs193p/common.words
//
//  Added double-quotes around words and comma at end:
//    open terminal window
//    sed -E 's/[^[:space:]]+/"&",/g' input.txt > output.txt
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
