//
//  ViewController.swift
//  Hangman
//
//  Created by Phil Stern on 11/22/26.
//

import UIKit

struct Constant {
    static let buttonUnusedColor = #colorLiteral(red: 0.8039215803, green: 0.8039215803, blue: 0.8039215803, alpha: 1)
    static let buttonUsedColor = #colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)
    static let numberOfLetters = 6
    static let maxNumberOfBodyParts = 6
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
                messageLabel.text = "You won!"
                playAgainButton.isHidden = false
            case .lost:
                messageLabel.text = "You lost!"
                playAgainButton.isHidden = false
            default:  // inProgress
                messageLabel.text = ""
            }
        }
    }
        
    @IBOutlet weak var gallowsView: GallowsView!
    @IBOutlet weak var wordView: WordView!
    @IBOutlet weak var keyboardView: UIView!
    @IBOutlet weak var messageLabel: UILabel!
    @IBOutlet weak var playAgainButton: UIButton!
    
    // MARK: -
    
    override func viewDidLoad() {
        super.viewDidLoad()
        playAgainButton.isHidden = true
        createButtons()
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
        messageLabel.text = ""
        updateViewFromModel()
    }
    
    private func updateViewFromModel() {
        gameStatus = hangman.gameStatus
        wordView.word = hangman.exposedWord
        gallowsView.numberOfBodyParts = hangman.numberOfWrongGuesses
    }

    private func createButtons() {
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
    
    @objc private func buttonTapped(_ sender: UIButton) {
        guard gameStatus == .inProgress else { return }
        sender.backgroundColor = Constant.buttonUsedColor
        sender.isEnabled = false
        hangman.guessLetter(Character(sender.titleLabel!.text!))
        updateViewFromModel()
    }
    
    @IBAction func playAgainSelected(_ sender: UIButton) {
        hangman.reset()
        buttons.forEach { $0.backgroundColor = Constant.buttonUnusedColor }
        buttons.forEach { $0.isEnabled = true }
        gameStatus = .inProgress
        playAgainButton.isHidden = true
        updateViewFromModel()
    }
}
