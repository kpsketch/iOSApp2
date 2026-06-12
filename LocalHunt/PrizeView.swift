import SwiftUI

struct PrizeView: View {

    let foundCount: Int

    var body: some View {
        VStack(spacing: 25) {

            Text("Reward Status")
                .font(.largeTitle)
                .fontWeight(.bold)

            Image(systemName: prizeIcon)
                .font(.system(size: 70))
                .foregroundColor(prizeColor)

            Text(prizeMessage)
                .font(.title2)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Text("Items Found: \(foundCount)/10")
                .font(.headline)

            ProgressView(value: Double(foundCount), total: 10)
                .padding()

            Spacer()
        }
        .padding()
        .navigationTitle("Prizes")
    }

    var prizeMessage: String {
        if foundCount >= 10 {
            return "$5000 Grand Prize Entry!"
        } else if foundCount >= 7 {
            return "20% Discount Code Earned"
        } else if foundCount >= 5 {
            return "10% Discount Code Earned"
        } else {
            return "Keep hunting to unlock rewards."
        }
    }

    var prizeIcon: String {
        if foundCount >= 10 {
            return "trophy.fill"
        } else if foundCount >= 5 {
            return "gift.fill"
        } else {
            return "magnifyingglass"
        }
    }

    var prizeColor: Color {
        if foundCount >= 10 {
            return .yellow
        } else if foundCount >= 5 {
            return .green
        } else {
            return .blue
        }
    }
}

#Preview {
    PrizeView(foundCount: 7)
}
