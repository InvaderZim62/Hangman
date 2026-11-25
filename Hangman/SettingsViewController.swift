//
//  SettingsViewController.swift
//  Hangman
//
//  Created by Phil Stern on 11/25/26.
//

import UIKit

class SettingsViewController: UIViewController {
    
    var wordSize = 6
    var numberOfGuesses = 6
    var updateSettings: (() -> Void)?  // callback

    @IBOutlet weak var wordSizeControl: UISegmentedControl!
    @IBOutlet weak var numberOfGuessesControl: UISegmentedControl!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        wordSizeControl.selectedSegmentIndex = wordSize - 3
        numberOfGuessesControl.selectedSegmentIndex = numberOfGuesses - 6
    }

    @IBAction func wordSizeSelected(_ sender: UISegmentedControl) {
        wordSize = sender.selectedSegmentIndex + 3
        updateSettings?()
    }
    
    @IBAction func numberOfGuessesSelected(_ sender: UISegmentedControl) {
        numberOfGuesses = sender.selectedSegmentIndex + 6
        updateSettings?()
    }
    
    @IBAction func doneSelected(_ sender: UIButton) {
        presentingViewController?.dismiss(animated: true)
    }
}
