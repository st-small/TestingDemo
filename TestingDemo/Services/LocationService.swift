import MapKit

// 1. Мок
// 2. Реальный сервис
//protocol LocationService {
//	func getCoordinate(for cityItem: CityItem?) async throws -> MKCoordinateRegion
//	func setMapCoordinate(from cityItem: CityItem?) async throws(MapCoordinateError) -> MKCoordinateRegion
//}

enum MapCoordinateError: Error {
	case emptyCoordinates
}

// Такую модель нам дал Бэкендер, поскольку он использует библиотеку
// В библиотеке географические координаты (широта и долгота) представлены в виде строк.
struct CityItem: Decodable, Identifiable {
	let id: Int
	var lat: String?
	var lon: String?
	var value: String
}

struct LocationService {
//	func getCoordinate(for cityItem: CityItem?) async throws(MapCoordinateError) -> MKCoordinateRegion {
//		let cityItems = try await networkClient.searchAddress(query)
//		let city: CityItem? = cityItems.first { $0.value == query }
//			// ...
//	}

	func setMapCoordinate(from cityItem: CityItem?) async throws(MapCoordinateError) -> MKCoordinateRegion {
		guard let cityItem = cityItem,
					let latString = cityItem.lat,
					let lonString = cityItem.lon,
					let latitude = Double(latString),
					let longitude = Double(lonString) else { throw .emptyCoordinates }

		let center = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
		return MKCoordinateRegion(center: center, span: MKCoordinateSpan(latitudeDelta: 0.001, longitudeDelta: 0.001))
	}
}
