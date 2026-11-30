//
//  ContentView.swift
//  Ring_of_Fire
//
//  Created by Georg Kögl on 27.04.21.
//

import SwiftUI

struct ContentView: View {
    @State private var isGameViewPresented = false
    @State private var isRuleEditorPresented = false

    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()

            VStack(spacing: 24) {
                Button(action: {
                    isGameViewPresented.toggle()
                }) {
                    Text("Play Game")
                        .foregroundColor(.black)
                        .font(.custom("PressStart2P-Regular", size: 28))
                }
                .fullScreenCover(isPresented: $isGameViewPresented) {
                    GameView()
                }

                Button(action: {
                    isRuleEditorPresented.toggle()
                }) {
                    Text("Edit Rules")
                        .foregroundColor(.black)
                        .font(.custom("PressStart2P-Regular", size: 20))
                }
                .fullScreenCover(isPresented: $isRuleEditorPresented) {
                    RuleEditorView()
                }
            }
        }
    }
}
