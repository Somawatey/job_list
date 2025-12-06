# API Model Documentation

## Updated Model Structure

The models have been updated to match the actual API response structure. Here's a breakdown:

### Main Job Model
```dart
class Job {
  final int? id;
  final User? createdBy;
  final TypeWork? jbTypeWork;
  final ExperienceLevel? jbExperienceLevel;
  final Industry? jbIndustry;
  final Address? address;
  final List<JobFile>? jbFiles;
  final List<CompanyHub>? jbCompanyHub;
  final int? applyRecordCount;
  final String? title;
  final String? description;
  final int? numPosition;
  final String? skills;
  final String? experience;
  final String? salaryMin;
  final String? salaryMax;
  final String? startDate;
  final String? endDate;
  final String? contactPerson;
  final String? createdAt;
}
```

### Helper Getters
The Job model includes convenient helper getters:
- `companyName` - Gets company name from jbCompanyHub
- `companyLogo` - Gets company logo URL from jbCompanyHub
- `companySpecialize` - Gets company specialization
- `jobType` - Gets job type name from jbTypeWork
- `experienceLevel` - Gets experience level name
- `industry` - Gets industry name
- `province` - Gets province name from address
- `district` - Gets district name from address
- `jobImage` - Gets first job image from jbFiles

### Nested Models

#### User Model
Contains user information of the job creator:
- id, userCode, fullname, phoneNumber, email, profileImage, dob, online

#### Company Model
Complete company information:
- id, name, logo, description, email, phone, website, specialize

#### Address Model
Location information with nested province and district:
```dart
class Address {
  final Province? province;
  final District? district;
  final String? houseNumber;
  final String? streetNumber;
}
```

#### TypeWork, ExperienceLevel, Industry
Each has:
- Reference object with id and code
- name and languageCode

## API Response Structure

The API returns data in this format:
```json
{
  "success": true,
  "message": "Success",
  "data": [
    {
      "id": 1,
      "title": "Python Backend Developer",
      "skills": "Python, Django, SQL, API",
      "salary_min": "800.00",
      "salary_max": "1500.00",
      "apply_record_count": 5,
      "created_at": "2025-11-27T08:42:46.316711",
      "jb_company_hub": [
        {
          "jb_company": {
            "name": "ACLEDA Bank Plc.",
            "logo": "/static/media/.../logo/1.jpg",
            "specialize": "Banking & Finance"
          }
        }
      ],
      "address": {
        "province": {
          "name": "Banteay Meanchey"
        },
        "district": {
          "name": "Mongkol Borei"
        }
      },
      "jb_type_work": {
        "name": "Internship"
      },
      "jb_experience_level": {
        "name": "Entry Level"
      },
      "jb_industry": {
        "name": "Infrastructure, Cloud & Security"
      }
    }
  ],
  "total_records": 100,
  "current_page": 1,
  "total_pages": 5
}
```

## Image URLs

Company logos and job images are relative paths. The full URL is constructed as:
```dart
'${AppConstants.apiBaseUrl}${job.companyLogo}'
// Example: https://sme.sosme.api.elitevigour.com/static/media/.../logo/1.jpg
```

## Usage in UI

```dart
// Accessing job data
Text(job.title ?? 'Untitled Job')
Text(job.companyName ?? 'Unknown Company')
Text(job.companySpecialize ?? '')
Text('${job.applyRecordCount ?? 0} applications')
Text('${job.province} • ${job.district}')

// Company logo
CachedNetworkImage(
  imageUrl: '${AppConstants.apiBaseUrl}${job.companyLogo}',
)
```

## Date Formatting

The `createdAt` field contains ISO 8601 timestamps:
- Format: "2025-11-27T08:42:46.316711"
- Parsed and formatted to show relative time in Khmer

## Salary Information

Salary fields are strings (can contain decimal values):
- `salary_min`: "800.00"
- `salary_max`: "1500.00"
- Display as: "$800 - $1500" or "800៛ - 1500៛"
