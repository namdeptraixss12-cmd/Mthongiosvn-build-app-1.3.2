import Foundation

struct LogEntry: Identifiable, Hashable {
    let id = UUID()
    let timestamp: String
    let message: String
}

final class Logger: ObservableObject {
    static let shared = Logger()
    @Published var entries: [LogEntry] = []

    private let formatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "HH:mm:ss"
        return df
    }()

    func log(_ message: String) {
        let time = formatter.string(from: Date())
        let entry = LogEntry(timestamp: time, message: message)
        DispatchQueue.main.async {
            self.entries.append(entry)
        }
    }

    func clear() {
        DispatchQueue.main.async {
            self.entries.removeAll()
        }
    }

    var formattedText: String {
        entries.map { "[\($0.timestamp)] \($0.message)" }.joined(separator: "\n")
    }
}
