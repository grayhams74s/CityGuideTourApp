//
//  PlacesViewModel.swift
//  CityTourGuideApp
//
//  Created by felix angcot jr on 2/16/26.
//

import SwiftUI
import Combine  // Add this import
import CoreLocation

//1. Instance CoreLocation Manager
//2. Ask the user for location permissions
//3. Core Location Manager Delegate


@MainActor
class PlacesViewsModel: NSObject, ObservableObject {
   
    private let apiClient = APIClient()
    private let locationManager = CLLocationManager()
    private let apiKey = "YOUR_GOOGLE_MAP_API_KEY_HERE" // Add your Google API key
    private var lastLocation: CLLocation?

    
    @Published var selectedKeyword: Keyword = .cafe
    @Published var places: [PlacesRowModel] = [] // Changed to array of PlaceModel
    @Published var loadingState = false
    @Published var alertTitle = ""
    @Published var alertMessage = ""
    @Published var alertShow = false
    @Published var selectedPlace: PlacesRowModel?
    
    override init() {
        super.init()
        locationManager.delegate = self
        locationManager.requestWhenInUseAuthorization()
    }
        
    func fetchplaces(location: CLLocation) async {
        print("DEBUG: latitude \(location.coordinate.latitude) and longitude \(location.coordinate.longitude)")
        
        loadingState = true
        let result = await apiClient.getPlaces(forKeyword: selectedKeyword.apiName, location: location)
        
        switch result {
        case .success(let placesResponseModel):
            let places = placesResponseModel.results
            loadingState = false
            self.places = places.compactMap { PlacesRowModel(places: $0, apiKey: apiKey) }
        case .failure(let placesError):
            switch placesError {
            case .invalidResponse:
                alertTitle = "Something Has Gone Wrong"
                alertMessage = "We apologize and we are looking into the issue. Please try again later"
                alertShow = true
            case .apiError:
                alertTitle = "Something Has Gone Wrong"
                alertMessage = "Please try again later"
                alertShow = true
            default:
            break
            }
            loadingState = false
        }
        loadingState = false
    }
    
    func refreshPlaces() {
        guard let location = lastLocation else { return }
        Task {
            await fetchplaces(location: location)
        }
    }

}

extension PlacesViewsModel: CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            locationManager.requestLocation()
        case .denied:
            print("Location Denied")
        default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.first else { return }
        lastLocation = location
        Task {
            await fetchplaces(location: location)
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get user location: \(error.localizedDescription)")
    }
}
