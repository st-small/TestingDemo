import Combine
import SwiftUI

public final class MapScreenViewModel: ObservableObject {
	
	@Published
	var usersGeo: Coordinate?

	var isAllowGeoLocation: Bool {
		locationManager.isAuthorized
	}

	private var locationManager = GeoLocationManager()
	
	private var cancellables: Set<AnyCancellable> = []
	
	public init() {
		locationManager.$userLocation
			.receive(on: DispatchQueue.main)
			.sink { [weak self] location in
				self?.usersGeo = location
			}
			.store(in: &cancellables)
	}
	
	public func checkUserGeoPosition() {
//		locationManager.startLocationServices()
	}
	
	public func stopObserving() {
		locationManager.stop()
	}
}
