import SwiftUI

struct CardDetailView: View {
    var title: String
    var subtitle: String
    var imageName: String

    var body: some View {
        VStack(spacing: 20) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 200)
                .cornerRadius(16)
                .shadow(radius: 10)

            Text(title)
                .font(.largeTitle)
                .fontWeight(.bold)

            Text(subtitle)
                .font(.title3)
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding()
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CardDetailView(
        title: "Kopi01",
        subtitle: "Build UI with less code",
        imageName: "kopi01"
    )
}
