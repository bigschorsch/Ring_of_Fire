//
//  CardView.swift
//  Ring_of_Fire
//
//  Created by Georg Kögl on 31.10.25.
//

import SwiftUI

struct CardView: View {
    @Binding var card: PlayingCard
    let total: Int
    let index: Int
    let size: CGSize
    
    @Binding var activeRuleCardID: UUID?
    @Binding var topZ: Double
    @State private var rotation: Double = 0
    
    
    var body: some View {
        Image(card.isFaceUp ? card.imageName : PlayingCard.backImageName)
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: size.width, height: size.height)
            .rotationEffect(.degrees(rotation))
            .offset(x: card.position.x, y: card.position.y)
            .zIndex(card.zIndex)
            .overlay(
                Group {
                    if card.isFaceUp, activeRuleCardID == card.id {
                        Text(ruleText)
                            .font(.custom("PressStart2P-Regular", size: 13))
                            .foregroundColor(.black)
                            .offset(y: -70)
                    }
                },
                alignment: .bottom
            )
            .gesture(
                DragGesture()
                    .onChanged { value in card.position = value.location }
                    .onEnded { _ in
                        
                        topZ += 1
                        card.zIndex = topZ
                        if card.isFaceUp == false {
                            withAnimation(.easeInOut(duration: 0.25)) {
                                card.isFaceUp.toggle()
                                rotation += 180
                                activeRuleCardID = card.id
                            }
                        }
                    }
            )
            .onAppear {
                // Kreisposition wie zuvor
                if card.position == .zero {
                    let angle = 2 * Double.pi / Double(total)
                    let radius = min(UIScreen.main.bounds.width, UIScreen.main.bounds.height) / 3
                    let x = CGFloat(radius * cos(angle * Double(index)))
                    let y = CGFloat(radius * sin(angle * Double(index)))
                    card.position = CGPoint(x: x, y: y)
                }
            }
    }
    private var ruleText: String {
        RulesStore().rule(for: card.rank)   // oder RulesStore als EnvironmentObject, wenn bevorzugt
    }
}
