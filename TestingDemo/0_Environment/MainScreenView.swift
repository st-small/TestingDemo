import SwiftUI

struct MainScreenView: View {
	var body: some View {
		NavigationStack {
			Form {
				NavigationLink(
					destination: TimerScreen.init,
					label: { Text("Timer case") }
				)

				NavigationLink(
					destination: MapScreen.init,
					label: { Text("Geolocation case") }
				)
			}
			.navigationTitle("Test cases")
		}
	}
}

#Preview {
	MainScreenView()
}
