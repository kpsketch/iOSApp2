import SwiftUI

struct HuntItemView: View {

    let item: HuntItem
    @Binding var foundCount: Int
    let resetNumber: Int

    @State private var found = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            HStack {
                Image(systemName: item.icon)
                    .foregroundColor(found ? .green : .blue)

                Text(item.name)
                    .font(.headline)

                Spacer()

                if found {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                }
            }

            Text(item.clue)
                .foregroundColor(.gray)

            Button {
                if !found {
                    found = true
                    foundCount += 1
                }
            } label: {
                Label(
                    found ? "Found" : "Mark Found",
                    systemImage: found ? "checkmark.circle.fill" : "camera.fill"
                )
            }
            .buttonStyle(.borderedProminent)
            .tint(found ? .green : .blue)
        }
        .padding(.vertical, 5)
        .onChange(of: resetNumber) {
            found = false
        }
    }
}

#Preview {
    HuntItemView(
        item: HuntItem(name: "Coffee Shop", clue: "Find a local café.", icon: "cup.and.saucer.fill"),
        foundCount: .constant(0),
        resetNumber: 0
    )
}
