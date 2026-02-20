//
//  PlacesRowModel.swift
//  CityGuideTourApp
//
//  Created by felix angcot jr on 2/19/26.
//

import Foundation


struct PlacesRowModel: Identifiable {
    let id: String
    let name: String
    let photoURL: URL
    let rating: Double
    let address: String
    
    init(places: PlaceDetailResponseModel, apiKey: String) {
        self.id = places.placeId
        self.name = places.name
        self.rating = places.rating ?? 0.00
        self.address = places.vicinity
        guard
            let photos = places.photos,
            let firstPhoto = photos.first,
            let photoURL = URL(string: "https://maps.googleapis.com/maps/api/place/photo?maxwidth=400&photoreference=\(firstPhoto.photoReference)&key=\(apiKey)")
        else {
            self.photoURL = URL(string: "https://example.com/placeholder.jpg")!
            return
        }
        self.photoURL = photoURL

    }
}

extension PlacesRowModel {
    static var mock: PlacesRowModel {
        let mockPlace = PlaceDetailResponseModel(
            placeId: "test-id",
            name: "Mock Cafe",
            rating: 4.2,
            vicinity: "456 Preview Ave",
            photos: [PhotoInfo(photoReference: "preview-photo-ref")]
        )
        return PlacesRowModel(places: mockPlace, apiKey: "DUMMY_KEY")
    }
}
