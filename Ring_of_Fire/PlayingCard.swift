//
//  PlayingCard.swift
//  Ring_of_Fire
//
//  Created by Georg Kögl on 31.10.25.
//
import Foundation

enum Suit: String, CaseIterable {
    case clubs, diamonds, hearts, spades

    var assetPart: String { "card_\(self.rawValue)" } // z. B. "card_spades"
}

enum Rank: CaseIterable {
    case two, three, four, five, six, seven, eight, nine, ten, jack, queen, king, ace

    var assetPart: String {
        switch self {
        case .two:   return "02"
        case .three: return "03"
        case .four:  return "04"
        case .five:  return "05"
        case .six:   return "06"
        case .seven: return "07"
        case .eight: return "08"
        case .nine:  return "09"
        case .ten:   return "10"
        case .jack:  return "J"
        case .queen: return "Q"
        case .king:  return "K"
        case .ace:   return "A"
        }
    }

    var storageKey: String { assetPart }
    
    static var all: [Rank] { [.two,.three,.four,.five,.six,.seven,.eight,.nine,.ten,.jack,.queen,.king,.ace] }
}

struct PlayingCard: Identifiable {
    let id = UUID()
    let suit: Suit
    let rank: Rank
    var isFaceUp = false
    var zIndex: Double = 0
    var position: CGPoint = .zero

    var imageName: String { "\(suit.assetPart)_\(rank.assetPart)" } // z. B. "card_spades_Q"
    static let backImageName = "card_back"
}
