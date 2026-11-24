//
//  ViewController.swift
//  Hangman
//
//  Created by Phil Stern on 11/22/26.
//

import UIKit

struct Constants {
    static let buttonUnusedColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)
    static let buttonUsedColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
    static let spaceBetweenKeysFactor: CGFloat = 0.06  // percent key width
}

class ViewController: UIViewController {
    
    var hangman = Hangman()
    var words = Words()
    var buttons = [UIButton]()
    var pastBound = CGRect.zero
        
    @IBOutlet weak var gallowsView: GallowsView!
    @IBOutlet weak var wordView: WordView!
    @IBOutlet weak var keyboardView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        createKeyboardButtons()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if view.bounds != pastBound {
            layoutKeyboard()
            pastBound = view.bounds
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        hangman.setHiddenWord(to: words.random(length: 6) ?? "ERROR")
        updateViewFromModel()
    }
    
    private func updateViewFromModel() {
        wordView.word = hangman.exposedWord
        gallowsView.numberOfParts = hangman.numberOfGuesses
    }

    private func createKeyboardButtons() {
        for letter in "ABCDEFGHIJKLMNOPQRSTUVWXYZ" {
            let button = UIButton()
            button.setTitle(String(letter), for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 22)
            button.setTitleColor(.black, for: .normal)
            button.backgroundColor = Constants.buttonUnusedColor
            button.addTarget(self, action: #selector(buttonTapped), for: .touchDown)
            button.addTarget(self, action: #selector(buttonReleased), for: .touchUpInside)
            buttons.append(button)
            keyboardView.addSubview(button)
        }
    }

    private func layoutKeyboard() {
        var grid = Grid(layout: .aspectRatio(1), frame: keyboardView.bounds)
        grid.cellCount = buttons.count
        for row in 0..<grid.dimensions.rowCount {
            for col in 0..<grid.dimensions.columnCount {
                let index = row * grid.dimensions.columnCount + col
                if let gridFrame = grid[row, col] {
                    let spaceBetweenKeys = Constants.spaceBetweenKeysFactor * gridFrame.size.width
                    let button = buttons[index]
                    button.frame = gridFrame.insetBy(dx: spaceBetweenKeys, dy: spaceBetweenKeys)
                }
            }
        }
    }
    
    @objc private func buttonTapped(_ sender: UIButton) {
        sender.backgroundColor = .tintColor
    }
    
    @objc private func buttonReleased(_ sender: UIButton) {
        // hold background color for short time, then fade to dark color
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            UIView.animate(withDuration: 0.1) {
                sender.backgroundColor = Constants.buttonUsedColor
            }
        }
        hangman.guessLetter(Character(sender.titleLabel!.text!))
        updateViewFromModel()
    }
}
