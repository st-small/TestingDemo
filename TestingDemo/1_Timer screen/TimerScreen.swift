import SwiftUI

public struct TimerScreen: View {
	
	@StateObject private var vm = TimerScreenViewModel()
	
	public var body: some View {
		ZStack {
			vm.screenColor.ignoresSafeArea()
		}
	}
}

#Preview {
	TimerScreen()
}
