import SwiftUI

// Model for each scavenger hunt item
struct HuntItem: Identifiable {
    let id = UUID()
    let name: String
    let clue: String
    let icon: String
}

struct ContentView: View {

    let huntItems = [
        HuntItem(name: "Coffee Shop", clue: "Find a local café.", icon: "cup.and.saucer.fill"),
        HuntItem(name: "Book Store", clue: "A place full of books.", icon: "book.fill"),
        HuntItem(name: "Movie Theatre", clue: "Watch a movie here.", icon: "film.fill"),
        HuntItem(name: "Pizza Shop", clue: "Find a slice of pizza.", icon: "fork.knife"),
        HuntItem(name: "Bakery", clue: "Fresh bread and muffins.", icon: "birthday.cake.fill"),
        HuntItem(name: "Ice Cream Shop", clue: "Frozen treats here.", icon: "snowflake"),
        HuntItem(name: "Toy Store", clue: "A fun place for kids.", icon: "gift.fill"),
        HuntItem(name: "Flower Shop", clue: "Beautiful flowers.", icon: "leaf.fill"),
        HuntItem(name: "Restaurant", clue: "Enjoy a meal here.", icon: "takeoutbag.and.cup.and.straw.fill"),
        HuntItem(name: "Sports Store", clue: "Equipment for sports.", icon: "sportscourt.fill")
    ]

    @State private var foundCount = 0
    @State private var resetNumber = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {

                Text("Explore Waterloo Hunt")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)

                Text("Find local businesses and earn rewards!")
                    .foregroundColor(.orange)

                ProgressView(value: Double(foundCount), total: 10)
                    .padding(.horizontal)

                Text("Items Found: \(foundCount)/10")
                    .font(.headline)

                if foundCount == 10 {
                    Text("🎉 Congratulations! You found everything.")
                        .font(.headline)
                        .foregroundColor(.green)
                        .multilineTextAlignment(.center)
                }

                List {
                    ForEach(huntItems) { item in
                        HuntItemView(
                            item: item,
                            foundCount: $foundCount,
                            resetNumber: resetNumber
                        )
                    }
                }

                HStack {
                    NavigationLink {
                        PrizeView(foundCount: foundCount)
                    } label: {
                        Label("Prize Status", systemImage: "gift.fill")
                    }
                    .buttonStyle(.borderedProminent)

                    Button {
                        foundCount = 0
                        resetNumber += 1
                    } label: {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                    }
                    .buttonStyle(.bordered)
                }
                .padding(.bottom)
            }
            .padding(.top)
            .navigationTitle("Local Hunt")
        }
    }
}

#Preview {
    ContentView()
}
