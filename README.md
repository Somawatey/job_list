## Project Structure

```
lib/
├── main.dart                                    # App entry point with Provider setup
│
├── data/
│   ├── dto/
│   │   └── mock_job_data.dart                  # Mock data for testing
│   └── network/
│       ├── api_endpoint.dart                   # API base URLs and endpoints
│       └── fetch_data.dart                     # HTTP client wrapper
│
├── models/                                      # Data models
│   ├── job_model.dart                          # Job entity
│   ├── job_list_response.dart                  # API response wrapper
│   ├── job_reference_model.dart                # TypeWork, Industry, etc.
│   ├── address_model.dart                      # Province, District
│   ├── company_model.dart                      # Company information
│   └── user_model.dart                         # User data
│
├── services/
│   └── job_service.dart                        # API service layer
│
└── ui/
    ├── provider/
    │   ├── asyncvalue.dart                     # State wrapper (loading/success/error)
    │   └── job_provider.dart                   # Business logic & state management
    │
    └── screens/
        └── job_list/
            ├── job_listing_screen.dart         # Main screen
            └── widget/
                ├── job_card.dart               # Individual job card
                ├── job_search_bar.dart         # Search input component
                ├── filter_chip.dart            # Filter button component
                └── job_filter_dialog.dart      # Filter bottom sheet
```

## Running the App

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```
2. **Update the API URL** in `lib/services/job_service.dart`

3. **Run the app**:
   ```bash
   flutter run
   ```

