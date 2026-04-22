import Foundation

/// Simulates a pre-async/await service that reports results through
/// completion handlers, the kind of API continuations exist to wrap.
@MainActor
final class LegacyWeatherService {

    // MARK: - Callback-based API (the "legacy" layer)

    func fetchTemperature(
        for city: String,
        completion: @escaping @Sendable (Result<Double, Error>) -> Void
    ) {
        DispatchQueue.global().asyncAfter(deadline: .now() + 1.0) {
            let simulated = Double.random(in: 55...95)
            completion(.success(simulated))
        }
    }

    // MARK: - Wrapped with checked continuation

    func temperatureChecked(for city: String) async throws -> Double {
        try await withCheckedThrowingContinuation { continuation in
            fetchTemperature(for: city) { result in
                switch result {
                case .success(let temp):
                    continuation.resume(returning: temp)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }

    // MARK: - Wrapped with unsafe continuation

    func temperatureUnsafe(for city: String) async -> Double {
        await withUnsafeContinuation { continuation in
            fetchTemperature(for: city) { result in
                switch result {
                case .success(let temp):
                    continuation.resume(returning: temp)
                case .failure:
                    continuation.resume(returning: -1)
                }
            }
        }
    }
}