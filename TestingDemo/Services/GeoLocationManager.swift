import CoreLocation

public struct Coordinate {
	let latitude: Double
	let longitude: Double
	
	public init(latitude: Double, longitude: Double) {
		self.latitude = latitude
		self.longitude = longitude
	}
	
	public init(_ location: CLLocation) {
		self.latitude = location.coordinate.latitude
		self.longitude = location.coordinate.longitude
	}
}

public final class GeoLocationManager: NSObject, CLLocationManagerDelegate {
	@Published var userLocation: Coordinate?

	@Published
	var isAuthorized = false

	private let manager = CLLocationManager()

	override public init() {
		super.init()
		manager.delegate = self
		manager.desiredAccuracy = kCLLocationAccuracyBest
		manager.distanceFilter = 10
	}

	public func stop() {
		manager.stopUpdatingLocation()
	}

	public func locationManager(
		_: CLLocationManager,
		didUpdateLocations locations: [CLLocation]
	) {
		guard let location = locations.last else { return }
		userLocation = Coordinate(location)
	}

	public func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
		switch manager.authorizationStatus {
		case .authorizedAlways, .authorizedWhenInUse:
			manager.startUpdatingLocation()
			isAuthorized = true
		case .notDetermined, .restricted, .denied:
			manager.requestWhenInUseAuthorization()
			isAuthorized = false
		@unknown default:
			manager.requestWhenInUseAuthorization()
			isAuthorized = false
		}
	}

	public func locationManager(
		_: CLLocationManager,
		didFailWithError error: any Error
	) {
		print(error.localizedDescription)
	}
}
