//
//  WordView.swift
//  Hangman
//
//  Created by Phil Stern on 11/22/26.
//

import UIKit

class WordView: UIView {
    
    var word = [Character]() {
        didSet {
            updateLabels()
            setNeedsDisplay()
        }
    }
    
    override var bounds: CGRect {
        didSet {
            updateLabels()
        }
    }
    
    private var labels = [UILabel]()
    
    private func updateLabels() {
        labels.forEach { $0.removeFromSuperview() }
        labels.removeAll()
        let letterWidth = bounds.width / CGFloat(word.count)
        let fontSize = min(letterWidth, 0.8 * bounds.height)
        for (index, letter) in word.enumerated() {
            let label = UILabel()
            label.text = String(letter)
            label.textAlignment = .center
            label.font = UIFont.systemFont(ofSize: fontSize)
            label.sizeToFit()
            label.center = CGPoint(x: (CGFloat(index) + 0.5) * letterWidth, y: bounds.midY)
            labels.append(label)
            addSubview(label)
        }
    }
    
    override func draw(_ rect: CGRect) {
        let lineLength: CGFloat = min(0.65 * bounds.width / CGFloat(labels.count), 50)
        let lineWidth = 5 - 0.25 * CGFloat(labels.count)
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
