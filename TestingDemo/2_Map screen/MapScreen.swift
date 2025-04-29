import SwiftUI

public struct MapScreen: View {
	
	@StateObject private var vm = MapScreenViewModel()
	
	public var body: some View {
		ZStack {
			Color.brown.opacity(0.3)
				.ignoresSafeArea()
			
			VStack {
				Text("User's geo position is:")
					.font(.largeTitle)
				
				if let latitude = vm.usersGeo?.latitude {
					Text("latitude: \(latitude)")
						.font(.title)
				}
				
				if let longitude = vm.usersGeo?.longitude {
					Text("longitude: \(longitude)")
						.font(.title)
				}
			}
			.multilineTextAlignment(.center)
		}
		.task {
			vm.checkUserGeoPosition()
		}
		.onDisappear {
			vm.stopObserving()
		}
	}
}

#Preview {
	MapScreen()
}
