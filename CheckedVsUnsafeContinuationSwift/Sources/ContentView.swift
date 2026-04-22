import SwiftUI

struct ContentView: View {
    @State private var checkedResult: String = ""
    @State private var unsafeResult: String = ""
    @State private var isLoadingChecked = false
    @State private var isLoadingUnsafe = false
    @State private var locationResult: String = ""
    @State private var isLoadingLocation = false

    private let legacyService = LegacyWeatherService()
    private let locationFetcher = LocationFetcher()

    var body: some View {
        NavigationStack {
            List {
                Section("Checked Continuation") {
                    Text("Uses withCheckedThrowingContinuation to wrap a callback-based weather lookup. If you resume twice or forget to resume, the runtime catches it.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Button {
                        isLoadingChecked = true
                        checkedResult = ""
                        Task {
                            do {
                                let temp = try await legacyService.temperatureChecked(for: "San Francisco")
                                checkedResult = "Temperature: \(temp)°F"
                            } catch {
                                checkedResult = "Error: \(error.localizedDescription)"
                            }
                            isLoadingChecked = false
                        }
                    } label: {
                        Label("Fetch with Checked", systemImage: "checkmark.shield")
                    }
                    .disabled(isLoadingChecked)

                    if isLoadingChecked {
                        ProgressView()
                    }

                    if !checkedResult.isEmpty {
                        Text(checkedResult)
                            .font(.body.monospaced())
                    }
                }

                Section("Unsafe Continuation") {
                    Text("Uses withUnsafeContinuation for the same operation. No runtime checks, so it is slightly faster but will silently break if misused.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Button {
                        isLoadingUnsafe = true
                        unsafeResult = ""
                        Task {
                            let temp = await legacyService.temperatureUnsafe(for: "New York")
                            unsafeResult = "Temperature: \(temp)°F"
                            isLoadingUnsafe = false
                        }
                    } label: {
                        Label("Fetch with Unsafe", systemImage: "bolt.shield")
                    }
                    .disabled(isLoadingUnsafe)

                    if isLoadingUnsafe {
                        ProgressView()
                    }

                    if !unsafeResult.isEmpty {
                        Text(unsafeResult)
                            .font(.body.monospaced())
                    }
                }

                Section("Location Example") {
                    Text("Wraps CLLocationManager delegate callbacks in a checked throwing continuation, just like the article example.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)

                    Button {
                        isLoadingLocation = true
                        locationResult = ""
                        Task {
                            do {
                                let location = try await locationFetcher.currentLocation()
                                locationResult = String(
                                    format: "Lat: %.4f, Lon: %.4f",
                                    location.coordinate.latitude,
                                    location.coordinate.longitude
                                )
                            } catch {
                                locationResult = "Error: \(error.localizedDescription)"
                            }
                            isLoadingLocation = false
                        }
                    } label: {
                        Label("Request Location", systemImage: "location")
                    }
                    .disabled(isLoadingLocation)

                    if isLoadingLocation {
                        ProgressView()
                    }

                    if !locationResult.isEmpty {
                        Text(locationResult)
                            .font(.body.monospaced())
                    }
                }
            }
            .navigationTitle("Continuations")
        }
    }
}