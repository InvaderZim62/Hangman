//
//  GallowsView.swift
//  Hangman
//
//  Created by Phil Stern on 11/22/26.
//

import UIKit

struct GallowsConst {
    static let bodyLineWidth: CGFloat = 6
    static let ropeLineWidth: CGFloat = 8
    static let gallowsLineWidth: CGFloat = 12
    static let headRadiusFactor: CGFloat = 0.06  // percent bounds.width
    static let bodyLengthFactor: CGFloat = 0.2  // percent bounds.height
    static let armLengthFactor: CGFloat = 0.15  // percent bounds.height
    static let legLengthFactor: CGFloat = 0.25  // percent bounds.height
}

class GallowsView: UIView {
    
    var numberOfBodyParts = 0 {  // 6 max
        didSet {
            setNeedsDisplay()
        }
    }
    
    lazy var headCenter = CGPoint(x: bounds.midX + 20, y: 0.25 * bounds.height)
    lazy var headRadius: CGFloat = GallowsConst.headRadiusFactor * bounds.width
    
    override func draw(_ rect: CGRect) {
        drawRope()
        drawGallows()
        if numberOfBodyParts > 0 { drawHead() }
        if numberOfBodyParts > 1 { drawBody() }
        if numberOfBodyParts > 2 { drawLeftArm() }
        if numberOfBodyParts > 3 { drawRightArm() }
        if numberOfBodyParts > 4 { drawLeftLeg() }
        if numberOfBodyParts > 5 { drawRightLeg() }
    }
    
    private func drawRope() {
        let line = UIBezierPath()
        line.move(to: CGPoint(x: headCenter.x, y: 0.03 * bounds.height))
        line.addLine(to: CGPoint(x: headCenter.x, y: headCenter.y - headRadius))
        UIColor.black.setStroke()
        line.lineWidth = GallowsConst.ropeLineWidth
        line.stroke()
    }

    private func drawGallows() {
        let line = UIBezierPath()
        line.move(to: CGPoint(x: headCenter.x + GallowsConst.ropeLineWidth / 2, y: 0.03 * bounds.height))
        line.addLine(to: CGPoint(x: 0.2 * bounds.width, y: 0.03 * bounds.height))
        line.addLine(to: CGPoint(x: 0.2 * bounds.width, y: 0.97 * bounds.height))
        line.addLine(to: CGPoint(x: 0.1 * bounds.width, y: 0.97 * bounds.height))
        line.addLine(to: CGPoint(x: 0.6 * bounds.width, y: 0.97 * bounds.height))
        UIColor.black.setStroke()
        line.lineWidth = GallowsConst.gallowsLineWidth
        line.stroke()
    }
    
    private func drawHead() {
        let circle = UIBezierPath(arcCenter: headCenter, radius: headRadius, startAngle: 0, endAngle: 2 * .pi, clockwise: true)
        circle.lineWidth = GallowsConst.bodyLineWidth
        UIColor.black.setStroke()
        circle.stroke()
    }
    
    private func drawBody() {
        let line = UIBezierPath()
        line.move(to: CGPoint(x: headCenter.x, y: headCenter.y + headRadius))
        line.addLine(to: CGPoint(x: headCenter.x, y: headCenter.y + headRadius + GallowsConst.bodyLengthFactor * bounds.height))
        UIColor.black.setStroke()
        line.lineWidth = GallowsConst.bodyLineWidth
        line.stroke()
    }
    
    private func drawLeftArm() {
        let line = UIBezierPath()
        line.move(to: CGPoint(x: headCenter.x,
                              y: headCenter.y + headRadius + 0.3 * GallowsConst.bodyLengthFactor * bounds.height))
        line.addLine(to: CGPoint(x: headCenter.x - GallowsConst.armLengthFactor * bounds.height,
                                 y: headCenter.y + headRadius + 0.2 * GallowsConst.bodyLengthFactor * bounds.height))
        UIColor.black.setStroke()
        line.lineWidth = GallowsConst.bodyLineWidth
        line.stroke()
    }
    
    private func drawRightArm() {
        let line = UIBezierPath()
        line.move(to: CGPoint(x: headCenter.x,
                              y: headCenter.y + headRadius + 0.3 * GallowsConst.bodyLengthFactor * bounds.height))
        line.addLine(to: CGPoint(x: headCenter.x + GallowsConst.armLengthFactor * bounds.height,
                                 y: headCenter.y + headRadius + 0.2 * GallowsConst.bodyLengthFactor * bounds.height))
        UIColor.black.setStroke()
        line.lineWidth = GallowsConst.bodyLineWidth
        line.stroke()
    }
    
    private func drawLeftLeg() {
        let line = UIBezierPath()
        line.move(to: CGPoint(x: headCenter.x,
                              y: headCenter.y + headRadius + GallowsConst.bodyLengthFactor * bounds.height))
        line.addLine(to: CGPoint(x: headCenter.x - 1.2 * GallowsConst.headRadiusFactor * bounds.width,
                                 y: headCenter.y + headRadius + (GallowsConst.bodyLengthFactor + GallowsConst.legLengthFactor) * bounds.height))
        UIColor.black.setStroke()
        line.lineWidth = GallowsConst.bodyLineWidth
        line.stroke()
    }
    
    private func drawRightLeg() {
        let line = UIBezierPath()
        line.move(to: CGPoint(x: headCenter.x,
                              y: headCenter.y + headRadius + GallowsConst.bodyLengthFactor * bounds.height))
        line.addLine(to: CGPoint(x: headCenter.x + 1.2 * GallowsConst.headRadiusFactor * bounds.width,
                                 y: headCenter.y + headRadius + (GallowsConst.bodyLengthFactor + GallowsConst.legLengthFactor) * bounds.height))
        UIColor.black.setStroke()
        line.lineWidth = GallowsConst.bodyLineWidth
        line.stroke()
    }
}
