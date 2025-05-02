import SwiftUI

public struct TimerScreen: View {
	
	@StateObject
	private var vm = TimerScreenViewModel()
	
	public var body: some View {
		VStack(alignment: .leading, spacing: 20) {
			Text("Повторно отправить код: \(vm.remainingSeconds)")
				.font(.title2.bold())
				.monospacedDigit()

			Button {
				vm.startTimer()
			} label: {
				Text("Запустить таймер")
					.font(.largeTitle.bold())
					.foregroundStyle(.white)
			}
			.opacity(vm.timerTask == nil ? 1 : 0)
			
			Button {
				vm.stopTimer()
			} label: {
				Text("Остановить таймер")
					.font(.largeTitle.bold())
					.foregroundStyle(.white)
			}
		}
		.animation(.smooth, value: vm.timerTask)
		.buttonStyle(.bordered)
		.buttonBorderShape(.roundedRectangle(radius: 14))
		.containerRelativeFrame([.horizontal, .vertical])
//		.background {
//			vm.screenColor.ignoresSafeArea()
//		}
	}
}

#Preview {
	TimerScreen()
}
