//
//  RulesStore.swift
//  Ring_of_Fire
//
//  Created by Georg Kögl on 01.11.25.
//
import Foundation

final class RulesStore: ObservableObject {
    // Key = Rank-Key, Value = Regeltext
    // Rank-Key definieren wir als Rank.storageKey (z. B. "02","10","J","Q","K","A")
    @Published private(set) var rulesByRank: [String: String] = [:]
    private let storageKey = "rankRules_v1"

    init() {
        load()
    }

    func rule(for rank: Rank) -> String {
        rulesByRank[rank.storageKey] ?? ""
    }

    func setRule(_ text: String, for rank: Rank) {
        rulesByRank[rank.storageKey] = text
        save()
    }

    private func save() {
        UserDefaults.standard.set(rulesByRank, forKey: storageKey)
    }

    private func load() {
        if let dict = UserDefaults.standard.dictionary(forKey: storageKey) as? [String: String] {
            self.rulesByRank = dict
        }
    }
}


