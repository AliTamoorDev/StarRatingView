//
//  StarShapeView.swift
//  ComponentsKit
//
//  Created by Ali Tamoor on 05/01/2026.
//

import SwiftUI

struct StarShapeView: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outerRadius = min(rect.width, rect.height) / 2
        let innerRadius = outerRadius * 0.4
        let numberOfPoints = 5
        
        var angle: CGFloat = -.pi / 2
        let angleIncrement = .pi * 2 / CGFloat(numberOfPoints * 2)
        
        var isOuterPoint = true
        var firstPoint = true
        
        for _ in 0..<(numberOfPoints * 2) {
            let radius = isOuterPoint ? outerRadius : innerRadius
            let x = center.x + cos(angle) * radius
            let y = center.y + sin(angle) * radius
            
            if firstPoint {
                path.move(to: CGPoint(x: x, y: y))
                firstPoint = false
            } else {
                path.addLine(to: CGPoint(x: x, y: y))
            }
            
            angle += angleIncrement
            isOuterPoint.toggle()
        }
        
        path.closeSubpath()
        return path
    }
}
