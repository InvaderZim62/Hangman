//
//  ViewController.swift
//  Hangman
//
//  Created by Phil Stern on 11/22/26.
//

import UIKit

struct Constants {
    static let spaceBetweenKeysFactor: CGFloat = 0.06  // percent key width
}

class ViewController: UIViewController {
    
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
        wordView.word = words.random(length: 6) ?? "ERROR"
    }

    private func createKeyboardButtons() {
        for letter in "ABCDEFGHIJKLMNOPQRSTUVWXYZ" {
            let button = UIButton()
            button.setTitle(String(letter), for: .normal)
//            button.setTitleColor(.black, for: .normal)
            button.backgroundColor = .lightGray
            button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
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
        print("tapped: \(sender.titleLabel?.text ?? "")")
    }
}
