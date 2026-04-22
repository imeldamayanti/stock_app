//
//  ContentView.swift
//  stock_app
//
//  Created by Imelda Damayanti on 18/04/26.

import SwiftUI
import Charts

struct ContentView: View {
    @State private var stock: Stocks?
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Learning Stocks")
                                .font(.largeTitle)
                                .bold()
                            
                            Spacer()
                            
//                            Image(systemName: "magnifyingglass")
//                                .font(.title2)
                        }
                        
                        Text("Master the markets through our curated educational journey. Your path to financial enlightenment starts here.")
                            .foregroundStyle(.secondary)
                    }
                    
                    
                    
                    if let stock = stock {
                        HStack(spacing: 0) {
                            
                            
                            // CARD 1
                            NavigationLink(destination: chartView(stock: loadStock()!)) {
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        VStack(alignment: .leading) {
                                            Text(stock.code)
                                                .font(.headline)
                                                .bold()
                                            
                                            Text(stock.name)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        
                                        Spacer()
                                        
                                        Circle()
                                            .fill(Color.blue)
                                            .frame(width: 32, height: 32)
                                    }
                                    
                                    MiniChart(stock: stock)
                                }
                                .padding()
                                .frame(width: 180)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.gray.opacity(0.9), lineWidth: 1)
                                )
                            }
                            .buttonStyle(.plain)
                        Spacer()
                            
                            // CARD 2
                            VStack(alignment: .leading, spacing: 12) {
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(stock.code)
                                            .font(.headline)
                                            .bold()
                                        
                                        Text(stock.name)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    
                                    Spacer()
                                    
                                    Circle()
                                        .fill(Color.blue)
                                        .frame(width: 32, height: 32)
                                }
                                
                                // MINI CHART
                                MiniChart(stock: loadStock()!)
                                
                            }
                            .padding()
                            .frame(width: 180)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.gray.opacity(0.9), lineWidth: 1)
                            )
                            .cornerRadius(20)
                        }
                    }
                    
                 
                    VStack(alignment: .leading, spacing: 16) {
                        
                        HStack {
                            Text("Latest News")
                                .font(.title2)
                                .bold()
                            
                            Spacer()
                            
                            Text("View All")
                                .foregroundStyle(.green)
                                .font(.subheadline)
                        }
                        
                        ForEach(0..<4) { _ in
                            HStack(spacing: 12) {
                                
                                Rectangle()
                                    .fill(Color.gray.opacity(0.4))
                                    .frame(width: 70, height: 70)
                                    .cornerRadius(8)
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("These stocks today’s movers:")
                                        .bold()
                                    
                                    Text("Morgan Stanley, Bank of America..")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .onAppear {
                stock = loadStock()
            }
        }
    }
}
#Preview {
    ContentView()
}
