import SwiftUI

struct HuntItemView: View {

    let item: HuntItem

    @Binding var foundCount: Int

    // Track whether item is found
    @State private var found = false

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            HStack {

                Image(systemName: "mappin.and.ellipse")
                    .foregroundColor(.blue)

                Text(item.name)
                    .font(.headline)
            }

            Text(item.clue)
                .foregroundColor(.gray)

            Button {

                // Prevent counting twice
                if !found {

                    found = true
                    foundCount += 1
                }

            } label: {

                Label(
                    found ? "Found" : "Mark Found",
                    systemImage: found
                    ? "checkmark.circle.fill"
                    : "camera.fill"
                )
            }
            .buttonStyle(.borderedProminent)
            .tint(found ? .green : .blue)
        }
        .padding(.vertical, 5)
    }
}

#Preview {

    HuntItemView(
        item: HuntItem(
            name: "Coffee Shop",
            clue: "Find a local café."
        ),
        foundCount: .constant(0)
    )
}
