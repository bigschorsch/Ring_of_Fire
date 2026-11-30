import SwiftUI

struct RuleEditorView: View {
    @Environment(\.presentationMode) private var presentationMode
    @StateObject private var store = RulesStore()
    
    private func sampleCard(for rank: Rank) -> PlayingCard {
        PlayingCard(suit: .hearts, rank: rank)
    }
  
        var body: some View {
            ZStack {
                Color.green.ignoresSafeArea()
                NavigationView {
                    List {
                        ForEach(Rank.all, id: \.self) { rank in
                            let card = sampleCard(for: rank)
                            RankRuleRow(
                                rank: rank,
                                imageName: card.imageName,
                                text: store.rule(for: rank)
                            ) { newText in
                                store.setRule(newText, for: rank)
                            }
                        }
                    }
                    .navigationBarTitle("Rules", displayMode: .inline)
                    .navigationBarItems(leading:
                                            Button("Close") {
                        presentationMode.wrappedValue.dismiss()
                    }
                        .font(.custom("PressStart2P-Regular", size: 10))
                    )
                }
            }
        }
    }

private struct RankRuleRow: View {
    let rank: Rank
    let imageName: String
    @State var text: String
    let onCommit: (String) -> Void

    var body: some View {
        ZStack {
            Color.green.ignoresSafeArea()
            HStack(alignment: .top, spacing: 12) {
                Image(imageName)
                    .resizable()
                    .interpolation(.none)
                    .frame(width: 40, height: 64)
                    .cornerRadius(4)
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(titleFor(rank))
                        .font(.custom("PressStart2P-Regular", size: 10))
                    
                    TextField("Enter Rule", text: $text)
                        .font(.custom("PressStart2P-Regular", size: 10))
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onChange(of: text) { newVal in
                            onCommit(newVal)
                        }
                }
            }
            .padding(.vertical, 4)
        }
    }
    private func titleFor(_ r: Rank) -> String {
        switch r {
        case .two: return "2"
        case .three: return "3"
        case .four: return "4"
        case .five: return "5"
        case .six: return "6"
        case .seven: return "7"
        case .eight: return "8"
        case .nine: return "9"
        case .ten: return "10"
        case .jack: return "Jack"
        case .queen: return "Queen"
        case .king: return "King"
        case .ace: return "Ace"
        }
    }
}
