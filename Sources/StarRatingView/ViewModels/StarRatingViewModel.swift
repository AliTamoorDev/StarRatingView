//
//  StarRatingViewModel.swift
//  ComponentsKit
//
//  Created by Ali Tamoor on 05/01/2026.
//

import Foundation
import SwiftUI

class StarRatingViewModel: ObservableObject {
    @Published var currentRating: Double = 0
    
    let configuration: StarRatingModel
    let onRatingChanged: ((Double) -> Void)?
    
    init(
        initialRating: Double,
        configuration: StarRatingModel,
        onRatingChanged: ((Double) -> Void)?
    ) {
        self.currentRating = initialRating
        self.configuration = configuration
        self.onRatingChanged = onRatingChanged
    }
    
    func calculateFillPercentage(for index: Int) -> CGFloat {
        let starValue = Double(index + 1)
        let normalizedRating = currentRating.clamped(to: 0...Double(configuration.totalStars))
        
        switch configuration.fillMode {
        case .full:
            return normalizedRating >= starValue ? 1.0 : 0.0
            
        case .precise:
            if normalizedRating >= starValue {
                return 1.0
            } else if normalizedRating > Double(index) {
                return CGFloat(normalizedRating - Double(index))
            } else {
                return 0.0
            }
            
        case .half:
            let halfStarValue = starValue - 0.5
            if normalizedRating >= starValue {
                return 1.0
            } else if normalizedRating >= halfStarValue {
                return 0.5
            } else {
                return 0.0
            }
        }
    }
    
    func handleTap(at index: Int) {
        guard configuration.isInteractive else { return }
        let newRating = calculateRating(for: index, position: 1.0)
        updateRating(newRating)
    }
    
    func handleDragChange(value: DragGesture.Value) {
        guard configuration.isInteractive else { return }
        
        let totalWidth = CGFloat(configuration.totalStars) * (configuration.starSize + configuration.starSpacing) - configuration.starSpacing
        let xPosition = max(0, min(value.location.x, totalWidth))
        
        let starIndex = Int(xPosition / (configuration.starSize + configuration.starSpacing))
        let positionInStar = (xPosition.truncatingRemainder(dividingBy: configuration.starSize + configuration.starSpacing)) / configuration.starSize
        
        let newRating = calculateRating(for: starIndex, position: positionInStar)
        let clampedRating = newRating.clamped(to: 0...Double(configuration.totalStars))
        currentRating = clampedRating
    }
    
    func handleDragEnd() {
        guard configuration.isInteractive else { return }
        onRatingChanged?(currentRating)
    }
    
    private func calculateRating(for index: Int, position: CGFloat) -> Double {
        var newRating: Double
        
        switch configuration.fillMode {
        case .full:
            newRating = Double(index + 1)
            
        case .precise:
            newRating = Double(index) + Double(position)
            
        case .half:
            if position <= 0.5 {
                newRating = Double(index) + 0.5
            } else {
                newRating = Double(index + 1)
            }
        }
        
        return newRating.clamped(to: 0...Double(configuration.totalStars))
    }
    
    private func updateRating(_ newRating: Double) {
        let clampedRating = newRating.clamped(to: 0...Double(configuration.totalStars))
        currentRating = clampedRating
        onRatingChanged?(clampedRating)
    }
}

private extension Comparable {
    func clamped(to range: ClosedRange<Self>) -> Self {
        return min(max(self, range.lowerBound), range.upperBound)
    }
}
