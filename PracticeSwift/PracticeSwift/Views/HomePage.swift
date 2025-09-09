import SwiftUI

struct HomePage: View {
    let cards = [
        ("Kopi01", "Build UI with less code", "kopi01"),
        ("Kopi02", "Design for iPhone & iPad", "kopi02"),
//        ("Kopi03", "Powerful desktop apps", "laptopcomputer"),
//        ("WatchOS", "Apps for Apple Watch", "applewatch"),
//        ("iPadOS", "Tablet experience", "ipad")
    ]

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(cards, id: \.0) { card in
                        NavigationLink {
                            CardDetailView(title: card.0, subtitle: card.1, imageName: card.2)
                        } label: {
                            CardView(title: card.0, subtitle: card.1, imageName: card.2)
                        }
                        .buttonStyle(PlainButtonStyle()) // Hilangkan efek tombol biru
                    }
                }
                .padding()
            }
            .navigationTitle("Home")
        }
    }
    
}

#Preview {
    HomePage()
}
