import SwiftUI

struct ProfilView: View {
    var body: some View {
        VStack(spacing: 20) {
            // Foto Profil
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 120, height: 120)
                .foregroundColor(.blue)
                .padding(.top, 40)

            // Informasi Pengguna
            Text("Pratama Raharja")
                .font(.title)
                .fontWeight(.semibold)

            Text("pratama@example.com")
                .font(.subheadline)
                .foregroundColor(.gray)

            Divider().padding(.vertical)

            // Info tambahan
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: "person")
                    Text("Username: pratama123")
                }

                HStack {
                    Image(systemName: "calendar")
                    Text("Bergabung sejak: Sep 2025")
                }

                HStack {
                    Image(systemName: "gear")
                    Text("Pengaturan Akun")
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)

            Spacer()

            // Tombol Keluar
            Button(action: {
                print("Logout tapped")
                // Tambahkan aksi logout jika perlu
            }) {
                Text("Logout")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.white)
                    .background(Color.red)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .navigationTitle("Profil")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ProfilView()
    }
}
