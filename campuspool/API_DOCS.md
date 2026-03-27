# CampusPool API Documentation

## Base URLs
- **Firebase Firestore**: Auto-managed by Firebase SDK
- **REST Endpoints**: Via Firebase Cloud Functions
- **Real-time**: Firestore Snapshots

## Authentication

All API requests require Firebase authentication. Include auth token in request headers.

```dart
// Example: Automatic with Firebase SDK
final user = FirebaseAuth.instance.currentUser;
final idToken = await user?.getIdToken();
```

## User Endpoints

### POST /api/users/signup
Create a new user account.

**Request Body:**
```json
{
  "email": "user@college.edu",
  "password": "SecurePassword123!",
  "fullName": "John Doe",
  "phoneNumber": "+1234567890",
  "college": "MIT"
}
```

**Response:**
```json
{
  "success": true,
  "uid": "user_id",
  "message": "Account created successfully"
}
```

### POST /api/users/login
Authenticate user.

**Request Body:**
```json
{
  "email": "user@college.edu",
  "password": "SecurePassword123!"
}
```

**Response:**
```json
{
  "success": true,
  "user": {
    "uid": "user_id",
    "email": "user@college.edu",
    "fullName": "John Doe"
  }
}
```

### GET /api/users/{userId}
Get user profile.

**Response:**
```json
{
  "id": "user_id",
  "email": "user@college.edu",
  "fullName": "John Doe",
  "phoneNumber": "+1234567890",
  "college": "MIT",
  "rating": 4.8,
  "totalRides": 25,
  "profileImage": "https://..."
}
```

### PUT /api/users/{userId}
Update user profile.

**Request Body:**
```json
{
  "fullName": "John Jane Doe",
  "phoneNumber": "+9876543210",
  "profileImage": "https://..."
}
```

## Rides Endpoints

### POST /api/rides/create
Create a new ride.

**Request Body:**
```json
{
  "driverId": "driver_uid",
  "pickupLocation": "MIT Campus",
  "pickupLat": 42.3601,
  "pickupLng": -71.0589,
  "dropLocation": "Harvard Square",
  "dropLat": 42.3736,
  "dropLng": -71.1190,
  "departureTime": "2024-03-27T14:00:00Z",
  "totalSeats": 4,
  "costPerPerson": 5.00,
  "routeDescription": "Via Cambridge"
}
```

**Response:**
```json
{
  "success": true,
  "rideId": "ride_id",
  "message": "Ride created successfully"
}
```

### GET /api/rides
List available rides.

**Query Parameters:**
```
status=active
pickupLocation=MIT
dropLocation=Harvard
departureTime=2024-03-27
limit=10
offset=0
```

**Response:**
```json
{
  "data": [
    {
      "id": "ride_id",
      "driverId": "driver_uid",
      "pickupLocation": "MIT Campus",
      "dropLocation": "Harvard Square",
      "departureTime": "2024-03-27T14:00:00Z",
      "availableSeats": 2,
      "costPerPerson": 5.00,
      "driverRating": 4.8
    }
  ],
  "total": 15
}
```

### GET /api/rides/{rideId}
Get ride details.

**Response:**
```json
{
  "id": "ride_id",
  "driverId": "driver_uid",
  "pickupLocation": "MIT Campus",
  "pickupLat": 42.3601,
  "pickupLng": -71.0589,
  "dropLocation": "Harvard Square",
  "dropLat": 42.3736,
  "dropLng": -71.1190,
  "departureTime": "2024-03-27T14:00:00Z",
  "totalSeats": 4,
  "availableSeats": 2,
  "costPerPerson": 5.00,
  "passengerIds": ["uid1", "uid2"],
  "status": "active",
  "routeDescription": "Via Cambridge"
}
```

### PUT /api/rides/{rideId}
Update ride (driver only).

**Request Body:**
```json
{
  "status": "started",
  "availableSeats": 1
}
```

### DELETE /api/rides/{rideId}
Cancel ride (driver only).

## Ride Requests Endpoints

### POST /api/ride-requests
Create a ride request.

**Request Body:**
```json
{
  "rideId": "ride_id",
  "passengerId": "passenger_uid",
  "driverId": "driver_uid",
  "seatsRequested": 1
}
```

**Response:**
```json
{
  "success": true,
  "requestId": "request_id",
  "status": "pending"
}
```

### GET /api/ride-requests/driver/{driverId}
Get requests for driver.

**Response:**
```json
{
  "data": [
    {
      "id": "request_id",
      "rideId": "ride_id",
      "passengerId": "passenger_uid",
      "seatsRequested": 1,
      "status": "pending",
      "requestedAt": "2024-03-27T13:00:00Z"
    }
  ]
}
```

### PUT /api/ride-requests/{requestId}/accept
Accept ride request (driver only).

**Response:**
```json
{
  "success": true,
  "message": "Request accepted"
}
```

### PUT /api/ride-requests/{requestId}/reject
Reject ride request (driver only).

**Response:**
```json
{
  "success": true,
  "message": "Request rejected"
}
```

## Ratings Endpoints

### POST /api/ratings
Create a rating.

**Request Body:**
```json
{
  "rideId": "ride_id",
  "ratedById": "rater_uid",
  "ratedUserId": "target_uid",
  "rating": 5,
  "comment": "Great driver!",
  "tags": ["safe", "polite", "friendly"]
}
```

**Response:**
```json
{
  "success": true,
  "ratingId": "rating_id"
}
```

### GET /api/ratings/user/{userId}
Get ratings for user.

**Response:**
```json
{
  "averageRating": 4.8,
  "totalRatings": 25,
  "ratings": [
    {
      "id": "rating_id",
      "rating": 5,
      "comment": "Great driver!",
      "ratedBy": "Jane Doe",
      "createdAt": "2024-03-27T15:00:00Z"
    }
  ]
}
```

## Error Responses

### 400 Bad Request
```json
{
  "error": true,
  "code": "invalid_request",
  "message": "Missing required fields"
}
```

### 401 Unauthorized
```json
{
  "error": true,
  "code": "auth_failed",
  "message": "Authentication failed"
}
```

### 403 Forbidden
```json
{
  "error": true,
  "code": "permission_denied",
  "message": "You don't have permission to perform this action"
}
```

### 404 Not Found
```json
{
  "error": true,
  "code": "not_found",
  "message": "Resource not found"
}
```

### 500 Internal Server Error
```json
{
  "error": true,
  "code": "server_error",
  "message": "An internal server error occurred"
}
```

## Rate Limiting

- **Free Tier**: 100 requests per minute
- **Premium**: 1000 requests per minute

Response headers include rate limit info:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1234567890
```

## Webhooks (Future)

Subscribe to real-time events:
- `ride.created`
- `ride.completed`
- `request.accepted`
- `rating.submitted`

## SDKs

- **Flutter**: Provided in app
- **Web**: Coming soon
- **JavaScript**: Coming soon
- **Python**: Coming soon

## Version History

### v1.0.0 (Current)
- Initial API release
- Core endpoints
- Firebase integration

### v1.1.0 (Planned)
- Webhooks support
- Advanced filtering
- Bulk operations

## Support

For API issues or questions:
- Email: api-support@campuspool.app
- Documentation: https://docs.campuspool.app
- GitHub Issues: https://github.com/campuspool/api/issues

---

Last Updated: March 27, 2024
