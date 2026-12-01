import SwiftUI

struct CreditsView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "checkmark.shield.fill")
                .font(.system(size: 48))
                .foregroundColor(.white)
            Text("Mthongiosvn Studio")
                .font(.title2.bold())
            Text("@Mthongiosvn")
                .font(.subheadline.monospaced())
                .foregroundColor(.secondary)
            Text("Phiên bản 1.3.1 (Build 9) • Tối ưu kiến trúc SwiftUI & Runtime Keyless Bypass.")
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
        .navigationTitle("Credits")
    }
}
