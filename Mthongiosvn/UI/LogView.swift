import SwiftUI
import UIKit

struct LogView: View {
    @EnvironmentObject var logger: Logger

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 6) {
                        if logger.entries.isEmpty {
                            Text("[Mthongiosvn Studio] No logs recorded yet.")
                                .font(.caption.monospaced())
                                .foregroundColor(.gray)
                        } else {
                            ForEach(logger.entries) { entry in
                                Text("[\(entry.timestamp)] \(entry.message)")
                                    .font(.caption.monospaced())
                                    .foregroundColor(.silverAccent)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                    .padding()
                }
                .background(Color.obsidianBase)
            }
            .navigationTitle("Console")
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button {
                        UIPasteboard.general.string = logger.formattedText
                    } label: {
                        Image(systemName: "doc.on.doc")
                    }
                    Button {
                        logger.clear()
                    } label: {
                        Image(systemName: "trash")
                    }
                }
            }
        }
    }
}
