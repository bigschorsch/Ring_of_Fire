//
//  Deck.swift
//  Ring_of_Fire
//
//  Created by Georg Kögl on 31.10.25.
//
import Foundation

struct Deck {
    var cards: [PlayingCard] = {
        var result: [PlayingCard] = []
        for suit in Suit.allCases {
            for rank in Rank.allCases {
                result.append(PlayingCard(suit: suit, rank: rank))
            }
        }
        return result
    }()
}
