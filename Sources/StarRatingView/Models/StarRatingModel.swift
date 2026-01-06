//
//  StarRatingModel.swift
//  ComponentsKit
//
//  Created by Ali Tamoor on 05/01/2026.
//

import Foundation
import SwiftUI

public enum StarFillMode {
    case full
    case precise
    case half
}

public struct StarRatingModel {
    public var totalStars: Int
    public var starSize: CGFloat
    public var starSpacing: CGFloat
    public var filledColor: Color
    public var emptyColor: Color
    public var fillMode: StarFillMode
    public var isInteractive: Bool
    
    public init(
        totalStars: Int = 5,
        starSize: CGFloat = 16,
        starSpacing: CGFloat = 4,
        filledColor: Color = .yellow,
        emptyColor: Color = .gray,
        fillMode: StarFillMode = .precise,
        isInteractive: Bool = false
    ) {
        self.totalStars = totalStars
        self.starSize = starSize
        self.starSpacing = starSpacing
        self.filledColor = filledColor
        self.emptyColor = emptyColor
        self.fillMode = fillMode
        self.isInteractive = isInteractive
    }
}
