//
//  ViewController.swift
//  Hangman
//
//  Created by Phil Stern on 11/22/26.
//
//  Notes:
//    SettingsViewController is a full view controller added in the Storyboard, but only a
//    small view is shown on screen.  It slides up from the bottom when the cog is tapped.
//
//    To make the SettingsViewController clear: (from: https://stackoverflow.com/a/33106533)
//    - Storyboard Segue
//      - Kind: Present Modally
//      - Presentation: Over Current Context
//    - Settings View Controller (in Storyboard)
//      - View
//        - Background: Clear Color
//        - Drawing: uncheck Opaque
//

import UIKit

struct Constant {
    static let buttonUnusedColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)
    static let buttonUsedColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
    static let spaceBetweenKeysFactor: CGFloat = 0.06  // percent key width
}

class ViewController: UIViewController {
    
    var hangman = Hangman()
    var words = Words()
    var buttons = [UIButton]()
    var pastBound = CGRect.zero
    
    var gameStatus = GameStatus.inProgress {
        didSet {
            switch gameStatus {
            case .won:
                messageLabel.text = "You got it!"
                playAgainButton.isHidden = false
            case .lost:
                messageLabel.text = "Try again!"
                playAgainButton.isHidden = false
            case .inProgress:
                messageLabel.text = ""
                playAgainButton.isHidden = true
            }
        }
    }
        
    @IBOutlet weak var gallowsView: GallowsView!
    @IBOutlet weak var wordView: WordView!
    @IBOutlet weak var keyboardView: UIView!
    @IBOutlet weak var guessesRemainingLabel: UILabel!
    @IBOutlet weak var messageLabel: UILabel!
    @IBOutlet weak var playAgainButton: UIButton!
    
    // MARK: -
    
    override func viewDidLoad() {
        super.viewDidLoad()
        getUserDefaults()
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
        hangman.reset()
        updateViewFromModel()
    }
    
    private func getUserDefaults() {
        let defaults = UserDefaults.standard
        if defaults.object(forKey: "numberOfLetters") != nil {
            hangman.numberOfLetters = defaults.integer(forKey: "numberOfLetters")
            hangman.maxNumberOfBodyParts = defaults.integer(forKey: "maxNumberOfBodyParts")
        }
    }
    
    private func saveUserDefaults() {
        let defaults = UserDefaults.standard
        defaults.set(hangman.numberOfLetters, forKey: "numberOfLetters")
        defaults.set(hangman.maxNumberOfBodyParts, forKey: "maxNumberOfBodyParts")
    }
    
    private func updateViewFromModel() {
        guessesRemainingLabel.text = "\(hangman.guessesRemaining) Left"
        gameStatus = hangman.gameStatus
        wordView.letters = hangman.exposedWord
        wordView.missedLetterIndexes = hangman.missedLetterIndexes
        gallowsView.numberOfBodyParts = hangman.numberOfWrongGuesses
        gallowsView.maxNumberOfBodyParts = hangman.maxNumberOfBodyParts
    }

    private func createKeyboardButtons() {
        for letter in "ABCDEFGHIJKLMNOPQRSTUVWXYZ" {
            let button = UIButton()
            button.setTitle(String(letter), for: .normal)
            button.titleLabel?.font = .systemFont(ofSize: 22)
            button.setTitleColor(.black, for: .normal)
            button.backgroundColor = Constant.buttonUnusedColor
            button.addTarget(self, action: #selector(buttonTapped), for: .touchDown)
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
                    let spaceBetweenKeys = Constant.spaceBetweenKeysFactor * gridFrame.size.width
                    let button = buttons[index]
                    button.frame = gridFrame.insetBy(dx: spaceBetweenKeys, dy: spaceBetweenKeys)
                }
            }
        }
    }
    
    @objc private func buttonTapped(_ button: UIButton) {
        guard gameStatus == .inProgress else { return }
        button.backgroundColor = Constant.buttonUsedColor
        button.isEnabled = false
        hangman.guessLetter(Character(button.titleLabel!.text!))
        updateViewFromModel()
    }
    
    @IBAction func playAgainSelected(_ sender: UIButton) {
        reset()
    }
    
    private func reset() {
        hangman.reset()
        buttons.forEach { $0.backgroundColor = Constant.buttonUnusedColor }
        buttons.forEach { $0.isEnabled = true }
        updateViewFromModel()
    }

    // MARK: - Segue
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "Show Settings" {
            if let svc = segue.destination as? SettingsViewController {
                svc.wordSize = hangman.numberOfLetters
                svc.numberOfGuesses = hangman.maxNumberOfBodyParts
                // provide callback for settings change
                svc.updateSettings = { [weak self] in
                    self?.hangman.numberOfLetters = svc.wordSize
                    self?.hangman.maxNumberOfBodyParts = svc.numberOfGuesses
                    self?.saveUserDefaults()
                    self?.reset()
                }
            }
        }
    }
}
