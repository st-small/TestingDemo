//
//  TestingDemoTests.swift
//  TestingDemoTests
//
//  Created by Stanly Shiyanovskiy on 29.04.2025.
//

import Testing
@testable
import class TestingDemo.TimerScreenViewModel

// struct
// class
// enum

//class ANotherTimeScreenTest {
//	let vm: TimerScreenViewModel?
//
//	init(vm: TimerScreenViewModel? = TimerScreenViewModel()) {
//		self.vm = vm
//	}
//
//	deinit {
//		vm = nil
//	}
//}

@Suite("Тесты экрана TimerScreen", .serialized)
struct TimeScreenTests {

	let vm = TimerScreenViewModel()
	let clock = ContinuousClock()

	@Test("Корректный цвет и задача")
	func clockLauchTime() async throws {
		#expect(vm.remainingSeconds == 60)
		#expect(vm.timerTask == nil)

		vm.startTimer()

//		let timeAwaited: Duration = clock.measure {
//			vm.startTimer()
//		}
//
//		#expect(timeAwaited < .seconds(1))

//		let currentTask = try #require(vm.timerTask)
//		print(try await currentTask.value)
//		#expect(vm.timerTask != nil)
//		try await Task.sleep(for: .seconds(1.1))
	}

	@Test("Один для всех")
	func remainingSecondsEnd() {
		#expect(vm.remainingSeconds == 60)
		#expect(vm.timerTask == nil)
	}
}

// 0. Timer().autoconnect() есть баг. Если ты уходишь в бэкграунд, т.е. меняешь состояние
// @Environment(\.scenePhase) var applocationPhase, то таймер работает какое-то время в background и затем
// приостанавливает свое выполнение. Это особенность работы RunLoop и Combine — таймер работает только, пока активен основной поток UI (main run loop).

// 1. Переход между этапами: Отправить код повторно через 60 секунд → Отправить код повторно через 90 секунд → стоп (корректное завершение).
// 2. Повторный вызов startTimer() сбрасывает таймер: Запустили таймер → Второй запуск через 5 секунд → Сбросили через 60 секунд
// 3. Выход пользователя с экрана → Вызов метода остановки таймера (таймер должен быть пустым, время заного)






// В случаях ниже, ты тестируешь логику VM, а не код фреймворка CoreLocation.
// 0. Рассчет расстояния, запрос в бэкенд, переключение тоггла
// 1. Построение пути/маршрута — промежуточные точки и конечный маршрут правильный

// Когда тестировать не нужно:
// 0. Геолокация используется однократно → Запросили доступ → Все
// 1. UI не ломается, если геолокация недоступна.
// 2. Не нужно писать Моки и/или DI, если нет ощутимой выгоды.

// В этом случае можно ограничиться ручным тестом, проверкой разрешений
// Или предоставить альтернативу — например, выбрать город вручную или сделать overlay с кнопкой перехода в настройки
// чтобы дать разрешение.

/*

📦 TestingDemo (наше приложение)
├── Services/
│   ├── GeoLocationManager.swift           			 ← Обёртка над CoreLocation  (не тестируем)
│   ├── protocol LocationService.swift           ← Протокол для выдачи координат (можно мокать). Нужно подумать, насколько нужен.
│		└── class LocationService.swift           	 ← Логика на основе координат (тестируем!) Но, данная логика как правило лежит в бэкенде.
│
├── Business/
│   └── MapViewModel.swift           ← ViewModel, подписана на LocationProvider

*/
