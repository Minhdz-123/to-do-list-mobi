# Hướng dẫn cấu hình Firebase

## Bước 1: Tạo Firebase Project

1. Truy cập [Firebase Console](https://console.firebase.google.com/)
2. Nhấn "Add project" hoặc "Thêm dự án"
3. Nhập tên dự án (ví dụ: "todo-list-app")
4. Chọn hoặc tắt Google Analytics (tùy chọn)
5. Nhấn "Create project"

## Bước 2: Thêm ứng dụng Android

1. Trong Firebase Console, chọn "Add app" > "Android"
2. Nhập package name: `com.example.to_do_list` (hoặc package name của bạn)
3. Tải file `google-services.json`
4. Đặt file vào thư mục `android/app/`
5. Thêm plugin vào `android/build.gradle` (nếu chưa có):
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.4.0'
   }
   ```
6. Thêm plugin vào `android/app/build.gradle` (cuối file):
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

## Bước 3: Bật Authentication

1. Trong Firebase Console, chọn "Authentication" > "Get started"
2. Chọn "Sign-in method"
3. Bật "Email/Password"
4. (Tùy chọn) Bật "Google" và cấu hình OAuth client

## Bước 4: Tạo Cloud Firestore Database

1. Chọn "Firestore Database" > "Create database"
2. Chọn chế độ: "Start in test mode" (để test) hoặc "Production mode" (cho production)
3. Chọn location (ví dụ: us-central)
4. Nhấn "Enable"

### Cấu trúc Firestore Rules (Test mode - chỉ để phát triển):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
      
      // Lists subcollection
      match /lists/{listId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
        
        // Tasks subcollection
        match /tasks/{taskId} {
          allow read, write: if request.auth != null && request.auth.uid == userId;
        }
      }
      
      // Focus sessions subcollection
      match /focus_sessions/{sessionId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
      
      // Gamification stats subcollection
      match /gamification_stats/{document} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }
  }
}
```

## Bước 5: (Tùy chọn) Cấu hình Cloud Messaging

1. Chọn "Cloud Messaging" trong Firebase Console
2. Thêm Server Key nếu cần (cho backend notifications)

## Bước 6: (Tùy chọn) Cấu hình Cloud Functions

1. Cài đặt Firebase CLI:
   ```bash
   npm install -g firebase-tools
   ```
2. Đăng nhập:
   ```bash
   firebase login
   ```
3. Khởi tạo Functions:
   ```bash
   firebase init functions
   ```

## Lưu ý bảo mật

⚠️ **QUAN TRỌNG**: 
- Firestore rules ở "test mode" chỉ dùng cho phát triển
- Cho production, cập nhật rules để bảo mật tốt hơn
- Không commit file `google-services.json` và `GoogleService-Info.plist` lên public repository

## Kiểm tra cấu hình

Sau khi hoàn thành, chạy ứng dụng và kiểm tra:
1. Có thể đăng ký tài khoản mới
2. Có thể đăng nhập
3. Dữ liệu được lưu vào Firestore

