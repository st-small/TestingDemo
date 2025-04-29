import Combine
import SwiftUI

public final class TimerScreenViewModel: ObservableObject {
	@Published var screenColor = Color.mint
	
	private let timer = Timer.publish(every: 3, on: .main, in: .common).autoconnect()
	private var cancellables: Set<AnyCancellable> = []
	
	public init() {
		timer
			.receive(on: DispatchQueue.main)
			.sink { [weak self] _ in
				self?.screenColor = .random
			}
			.store(in: &cancellables)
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
