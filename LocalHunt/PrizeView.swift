import SwiftUI

struct PrizeView: View {

    let foundCount: Int

    var body: some View {

        VStack(spacing: 25) {

            Text("Prize Status")
                .font(.largeTitle)
                .fontWeight(.bold)

            // All 10 items found
            if foundCount >= 10 {

                Label(
                    "$5000 Grand Prize Entry!",
                    systemImage: "trophy.fill"
                )
                .font(.title2)

            }

            // 7 or more items found
            else if foundCount >= 7 {

                Label(
                    "20% Discount Code Earned",
                    systemImage: "gift.fill"
                )
                .font(.title2)

            }

            // 5 or more items found
            else if foundCount >= 5 {

                Label(
                    "10% Discount Code Earned",
                    systemImage: "gift"
                )
                .font(.title2)

            }

            // Less than 5 items
            else {

                Label(
                    "Keep searching for more items.",
                    systemImage: "magnifyingglass"
                )
                .font(.title3)
            }

            Text("Items Found: \(foundCount)")
                .font(.headline)

            Spacer()
        }
        .padding()
        .navigationTitle("Rewards")
    }
}

#Preview {
    PrizeView(foundCount: 7)
}
