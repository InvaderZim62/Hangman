//
//  WordView.swift
//  Hangman
//
//  Created by Phil Stern on 11/22/26.
//

import UIKit

class WordView: UIView {
    
    var characters = [Character]() {
        didSet {
            if characters.count != oldValue.count {
                createLabels()
            }
            updateLabels()
            setNeedsDisplay()
        }
    }
    
    var missedLetterIndexes = [Int]() {
        didSet {
            updateLabels()
            setNeedsDisplay()
        }
    }
    
    override var bounds: CGRect {
        didSet {
            if bounds != oldValue {
                updateLabels()
                setNeedsDisplay()
            }
        }
    }
    
    private var labels = [UILabel]()
    
    // create one label for each letter (or space)
    private func createLabels() {
        labels.forEach { $0.removeFromSuperview() }
        labels.removeAll()
        for _ in 0..<characters.count {
            let label = UILabel()
            labels.append(label)
            addSubview(label)
        }
    }
    
    // put letters (or spaces) into labels, and set their positions
    private func updateLabels() {
        let letterWidth = bounds.width / CGFloat(characters.count)
        let fontSize = min(letterWidth, 0.8 * bounds.height)
        for (index, label) in labels.enumerated() {
            let letter = characters[index]
            label.text = String(letter)
            label.textAlignment = .center
            label.font = UIFont.systemFont(ofSize: fontSize)
            label.textColor = missedLetterIndexes.contains(index) ? .red : .black
            label.sizeToFit()
            label.center = CGPoint(x: (CGFloat(index) + 0.5) * letterWidth, y: bounds.midY)
        }
    }
    
    // draw an underline for each label
    override func draw(_ rect: CGRect) {
        let lineLength: CGFloat = min(0.65 * bounds.width / CGFloat(labels.count), 50)
        let lineWidth = 6 - 0.25 * CGFloat(labels.count)
        for label in labels {
            let lineLeft = CGPoint(x: label.frame.midX - lineLength / 2, y: label.frame.maxY - lineWidth / 2)
            let lineRight = CGPoint(x: label.frame.midX + lineLength / 2, y: label.frame.maxY - lineWidth / 2)
            let line = UIBezierPath()
            line.move(to: lineLeft)
            line.addLine(to: lineRight)
            line.lineWidth = lineWidth
            UIColor.black.setStroke()
            line.stroke()
        }
    }
}
