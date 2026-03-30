# 🗺️ CityTour – Places Discovery App

**CityTour** is a SwiftUI application that helps users discover nearby places such as restaurants, cafes, and tourist attractions.  

![done-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/be1974fd-a02e-4709-b1b8-a0073b87693a)

The app uses **CoreLocation** to detect the user’s location and **Google Maps Places API** to fetch nearby locations.

![done-ezgif com-video-to-gif-converter-2](https://github.com/user-attachments/assets/1ce44a27-3b85-428d-a0d7-8d195b2b5533)

It demonstrates building a **location-based iOS app** using modern SwiftUI architecture and asynchronous networking.

---

# ✨ Features

### 📍 Location-Based Discovery
- Uses **CoreLocation** to detect the user’s current position
- Fetches nearby places based on location

### 🔎 Category Filtering
Users can filter places using horizontal keyword buttons such as:

![done-ezgif com-video-to-gif-converter-3](https://github.com/user-attachments/assets/03ebfeb5-5a9e-4804-a60d-839d3625af14)

- Restaurants 🍽️
- Cafes ☕
- Attractions 🏛️
- Parks 🌳

Selecting a category refreshes the results instantly.

### 🖼️ Place Photos
- Images are loaded using **Google Places Photo API**
- Displayed asynchronously with `AsyncImage`

### ⭐ Ratings
Each place displays:
- Star rating
- Address
- Photo preview

### 📄 Place Details
Tapping a place opens a **bottom sheet** with more details about the selected location.

### ⏳ Loading Indicators
- Progress indicators while fetching places
- Loading state when switching categories

### ⚠️ Error Handling
- Alerts are shown if the API fails or if location permissions are unavailable.

---

# 🛠️ Tech Stack

### Frontend
- **SwiftUI**
- **Navigation & Sheets**
- **AsyncImage**
- **LazyHStack**
- **List**

### APIs
- **Google Maps Places API**
- **Google Places Photo API**

### iOS Frameworks
- **CoreLocation** – user location detection

### Architecture
- **MVVM**

---

# 🧱 Architecture

The project follows the **MVVM (Model–View–ViewModel)** pattern.

## Views
- `PlacesView`
- `SheetItemView`

Responsibilities:
- Display UI
- Handle user interactions
- Present selected place details

## ViewModels
- `PlacesViewsModel`

Responsibilities:
- Fetch places from Google Maps API
- Manage loading state
- Store selected place
- Handle errors and alerts

## Models
- `Place`
- `Keyword`

Represents:
- Place name
- Rating
- Address
- Photo URL
- Category keyword

---

# 📱 App Screens

### 🏠 Places Screen
- Horizontal category filters
- List of nearby places
- Photos, ratings, and addresses

### 📄 Place Detail Sheet
- Opens when a place is selected
- Displays additional information

---

# 🔌 APIs Used

### Google Places API

Used to fetch nearby places.

