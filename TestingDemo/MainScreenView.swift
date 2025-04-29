import SwiftUI

struct MainScreenView: View {
    var body: some View {
        NavigationStack {
        	Form {
				NavigationLink(
					destination: { TimerScreen() },
					label: { Text("Timer case") }
				)
				
				NavigationLink(
					destination: { Text("Geolocation case") },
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
