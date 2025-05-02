	//
	//  AuthTimerRemaining.swift
	//  TestingDemo
	//
	//  Created by Nick Rossik on 4/29/25.
	//
import SwiftUI
import Combine

enum TimerRemainingOption: Int {
	case firstTime = 10
	case secondTime = 60
}

final class AuthTimerRemaining: ObservableObject {
	@Published
	var remainingSeconds: Int = TimerRemainingOption.firstTime.rawValue

	private var cancellable: AnyCancellable?
	private var currentOption: TimerRemainingOption = .firstTime

	var resendText: String {
		remainingSeconds == .zero ? "Отправить код повторно" : "Отправить код повторно через \(remainingSeconds)"
	}
}

extension AuthTimerRemaining {
	func stopTimer() {
		cancellable?.cancel()
	}

	func resetTimer() {
		stopTimer()
		remainingSeconds = currentOption.rawValue
	}

	func startTimer() {
		resetTimer()

		let timer = Timer
			.publish(every: 1, on: .main, in: .common)
			.autoconnect()

		cancellable = timer
			.sink { [weak self] _ in
				guard let self = self else { return }
				if self.remainingSeconds > 0 {
					self.remainingSeconds -= 1
				} else {
					self.handleTimerFinished()
				}
			}
	}

	private func handleTimerFinished() {
		stopTimer()
		switch currentOption {
			case .firstTime:
				currentOption = .secondTime
			case .secondTime:
				break
		}
			//		startTimer()
	}
}


struct AuthTimerExample: View {
	@StateObject
	private var authVM = AuthTimerRemaining()

	var body: some View {
		VStack {
			TextField("Введите код из СМС", text: .constant(""))
				.textFieldStyle(.roundedBorder)

			Text(authVM.resendText)
		}
		.task {
			authVM.startTimer()
		}
	}
}

#Preview {
	AuthTimerExample()
}
