//
//  GameView.swift
//  Ring_of_Fire
//
//  Created by Georg Kögl on 31.10.25.
//
import SwiftUI

struct GameView: View {
    @State private var deck = Deck()
    @State private var activeRuleCardID: UUID? = nil
    @State private var isContentViewPresented = false
    @State private var topZ: Double = 1
    func stack() {
        // Ziel links oben relativ zum Bildschirmmittelpunkt
        let screen = UIScreen.main.bounds
        let margin: CGFloat = 16
        let target = CGPoint(
            x: -(screen.width / 2) + (cardSize.width / 2) + margin,
            y: -(screen.height / 2) + (cardSize.height / 2) + margin
        )

        withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
            for i in deck.cards.indices {
                if deck.cards[i].isFaceUp {
                    topZ += 1
                    deck.cards[i].zIndex = topZ
                    deck.cards[i].position = target
                }
            }
        }
    }
    private var cardSize: CGSize {
        if UIDevice.current.userInterfaceIdiom == .phone {
            return CGSize(width: 100, height: 160)
        } else {
            return CGSize(width: 200, height: 320)
        }
    }

    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()
            ZStack {
                HStack {
                    Spacer()
                    VStack {
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Button(action: {
                            stack()
                        }) {
                            Text("Stack")
                                .foregroundColor(.black)
                                .font(.custom("PressStart2P-Regular", size: 20))
                        }
                        Spacer()
                    }
                    Spacer()
                    Spacer()
                    Spacer()
                    Spacer()
                    Spacer()
                    Spacer()
                    Spacer()
                    Spacer()
                    VStack {
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Spacer()
                        Button(action: {
                            isContentViewPresented.toggle()
                        }) {
                            Text("Back")
                                .foregroundColor(.black)
                                .font(.custom("PressStart2P-Regular", size: 20))
                        }
                        Spacer()
                    }
                    Spacer()
                }
                .fullScreenCover(isPresented: $isContentViewPresented) {
                    ContentView()
                }
                ForEach(deck.cards.indices, id: \.self) { index in
                    CardView(card: $deck.cards[index], total: deck.cards.count, index: index, size: cardSize, activeRuleCardID: $activeRuleCardID, topZ: $topZ)
                }
            }
        }
    }
}

