import Combine
import SwiftUI


// Swift 6 — изоляция данных
// nonosolated(unsafe)
//
// Rust
// MainActor -> DispatchQueue.main.async { }
// Sendable
// RC, ARC, Arena, Borrowing, NonFree — 17

// 1. File
// 2. fn parameter
// 3. fn body

//class Network {
//	func fetchData() -> Model {…}
//}

// ~Copyable, consume, borrowing

@globalActor
actor NetworkFetcher {
	static var shared: some Actor = NetworkFetcher()
}

public final class TimerScreenViewModel: ObservableObject {
	@Published
	public var remainingSeconds: Int = 60

	public let clock: any Clock<Duration>
	public var timerTask: Task<Void, Error>? = nil

	public init(clock: any Clock<Duration> = ContinuousClock()) {
		self.clock = clock
	}

	let data: [String] = []

	@NetworkFetcher
	public func startTimer() {
		timerTask = Task {
			while remainingSeconds > .zero {
				try await clock.sleep(for: .seconds(1))

//				let someData = await network.fetchData()

				await MainActor.run {
					self.remainingSeconds -= 1
//					data = someData
				}
			}
		}
	}


	public func stopTimer() {
		timerTask?.cancel()
		timerTask = nil
		remainingSeconds = 60
	}
}

extension Color {
	static var random: Color {
		let uiColor = UIColor(
			red: CGFloat.random(in: 0...1),
			green: CGFloat.random(in: 0...1),
			blue: CGFloat.random(in: 0...1),
			alpha: 1
		)
		
		return Color(uiColor: uiColor)
	}
}
