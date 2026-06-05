import SwiftUI

// Model for each scavenger hunt item
struct HuntItem: Identifiable {
    let id = UUID()
    let name: String
    let clue: String
}

struct ContentView: View {

    // List of hunt locations
    let huntItems = [

        HuntItem(
            name: "Coffee Shop",
            clue: "Find a local café."
        ),

        HuntItem(
            name: "Book Store",
            clue: "A place full of books."
        ),

        HuntItem(
            name: "Movie Theatre",
            clue: "Watch a movie here."
        ),

        HuntItem(
            name: "Pizza Shop",
            clue: "Find a slice of pizza."
        ),

        HuntItem(
            name: "Bakery",
            clue: "Fresh bread and muffins."
        ),

        HuntItem(
            name: "Ice Cream Shop",
            clue: "Frozen treats here."
        ),

        HuntItem(
            name: "Toy Store",
            clue: "A fun place for kids."
        ),

        HuntItem(
            name: "Flower Shop",
            clue: "Beautiful flowers."
        ),

        HuntItem(
            name: "Restaurant",
            clue: "Enjoy a meal here."
        ),

        HuntItem(
            name: "Sports Store",
            clue: "Equipment for sports."
        )
    ]

    // Tracks how many items were found
    @State private var foundCount = 0

    var body: some View {

        NavigationStack {

            VStack {

                Text("Explore Waterloo Hunt")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Find local businesses and earn rewards!")
                    .foregroundColor(.orange)
                    .padding(.bottom)

                Text("Items Found: \(foundCount)/10")
                    .font(.title3)
                    .fontWeight(.semibold)

                List {

                    // Display all hunt items
                    ForEach(huntItems) { item in

                        HuntItemView(
                            item: item,
                            foundCount: $foundCount
                        )
                    }
                }

                NavigationLink {

                    PrizeView(
                        foundCount: foundCount
                    )

                } label: {

                    Label(
                        "View Prize Status",
                        systemImage: "gift.fill"
                    )
                }
                .buttonStyle(.borderedProminent)
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
