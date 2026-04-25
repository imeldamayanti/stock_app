//
//  BottomSheet.swift
//  stock_app
//
//  Created by Aurora Purnawan on 23/04/26.
//

import SwiftUI

struct PatternBottomSheet: View {
    let pattern: CandlePattern
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(pattern.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 160)
                .frame(maxWidth: .infinity)
                .padding(.horizontal)
                .padding(.top, 16)
            
            Group {
                Text(pattern.name)
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.horizontal)
                
                Text(pattern.type)
                    .font(.caption)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(pattern.type == "Bearish" ? Color.red : Color.green)
                    .clipShape(Capsule())
                    .padding(.horizontal)
                
                Text(pattern.description)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
            
    }
}

