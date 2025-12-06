# API Integration Guide

## Quick Setup

### 1. Update API URL

Edit `lib/services/job_service.dart` and replace the base URL:

```dart
static const String baseUrl = 'YOUR_ACTUAL_API_URL_HERE';
// Example: 'https://api.sosme.com' or 'https://sosme-api.example.com'
```

### 2. Run the App

```bash
cd assignment
flutter pub get
flutter run
```

## API Response Structure

Based on the Postman collection, the expected response format is:

```json
{
  "success": true,
  "message": "Success",
  "data": [
    {
      "jb_post_id": 1,
      "jb_post_title": "Software Engineer, Frontend",
      "jb_company_name": "Google",
      "jb_company_logo": "https://...",
      "jb_industry_name": "Search & Technology",
      "jb_post_location": "Phnom Penh",
      "province_name": "ភ្នំពេញ",
      "district_name": "ទួលកោក",
      "jb_type_work_name": "Full-time",
      "jb_experience_level_name": "Mid-level",
      "jb_post_skill": "Programming, UX/UI Design",
      "jb_post_applicant_count": 42,
      "jb_post_created_at": "2024-11-01T10:30:00Z",
      "jb_post_salary_min": 1000,
      "jb_post_salary_max": 2000,
      "jb_post_salary_currency": "USD"
    }
  ],
  "total_records": 100,
  "current_page": 1,
  "total_pages": 5
}
```

## Models Created

### Job Model
Maps all job-related fields from the API response.

### JobListResponse Model
Wraps the complete API response including pagination data.

## Available Features

### Search
- Type in the search bar and press the search button
- Searches across job titles and company names

### Filters (UI Ready)
- Location filter button
- Job type/industry filter button
- Experience level filter button
- More filters button
- All show placeholder dialogs (ready for implementation)

### Job Cards
Each card displays:
- Company logo (with fallback icon)
- Company name and industry
- Job title
- Skills/requirements
- Location (province + district)
- Number of applicants
- Posted date (auto-formatted in Khmer)

### Interactions
- Pull to refresh
- Tap job cards (ready for navigation)
- Bookmark button (ready for implementation)
- Loading states
- Error handling with retry option

## Customization Tips

### Change Colors
Edit `lib/utils/constants.dart`:
```dart
class AppColors {
  static const Color primary = Color(0xFFFF6B00); // Change this
}
```

### Add Authentication
In `lib/services/job_service.dart`, add headers:
```dart
headers: {
  'Content-Type': 'application/json',
  'Accept': 'application/json',
  'Authorization': 'Bearer YOUR_TOKEN', // Add this
},
```

### Implement Filters
The filter buttons call `_showFilterDialog()`. Update this method to show actual filter options and apply them to the API call.

### Add Job Detail Page
Create a new screen and navigate to it when a job card is tapped:
```dart
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => JobDetailScreen(job: job),
    ),
  );
}
```
