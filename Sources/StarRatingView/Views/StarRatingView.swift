//
//  StarRatingView.swift
//  ComponentsKit
//
//  Created by Ali Tamoor on 05/01/2026.
//

import Foundation
import SwiftUI

public struct StarRatingView: View {
    @StateObject private var viewModel: StarRatingViewModel
    
    public init(
        rating: Double,
        configuration: StarRatingModel = StarRatingModel(),
        onRatingChanged: ((Double) -> Void)? = nil
    ) {
        _viewModel = StateObject(wrappedValue: StarRatingViewModel(
            initialRating: rating,
            configuration: configuration,
            onRatingChanged: onRatingChanged
        ))
    }
    
    public var body: some View {
        HStack(spacing: viewModel.configuration.starSpacing) {
            ForEach(0..<viewModel.configuration.totalStars, id: \.self) { index in
                starView(for: index)
                    .onTapGesture {
                        viewModel.handleTap(at: index)
                    }
                    .gesture(
                        viewModel.configuration.isInteractive ? dragGesture : nil
                    )
            }
        }
    }
    
    private func starView(for index: Int) -> some View {
        let fillPercentage = viewModel.calculateFillPercentage(for: index)
        
        return ZStack(alignment: .leading) {
            StarShapeView()
                .fill(viewModel.configuration.emptyColor)
            
            StarShapeView()
                .fill(viewModel.configuration.filledColor)
                .mask(
                    Rectangle()
                        .frame(width: viewModel.configuration.starSize * fillPercentage)
                        .frame(maxWidth: .infinity, alignment: .leading)
                )
        }
        .frame(width: viewModel.configuration.starSize, height: viewModel.configuration.starSize)
        .contentShape(Rectangle())
    }
    
    private var dragGesture: some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { value in
                viewModel.handleDragChange(value: value)
            }
            .onEnded { _ in
                viewModel.handleDragEnd()
            }
    }
}


#Preview(body: {
    StarRatingView(
        rating: 3,
        configuration: StarRatingModel(
            starSize: 30,
            isInteractive: true)
    )
})
