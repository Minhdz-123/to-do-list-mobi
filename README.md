# Todo List Application

Ứng dụng quản lý công việc (To-do List) với các tính năng:
- Quản lý tài khoản người dùng (Authentication)
- Quản lý công việc và danh sách (Task Management)
- Chế độ tập trung Pomodoro (Focus Mode)
- Hệ thống phần thưởng và thống kê (Gamification & Analytics)

## Công nghệ sử dụng

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase (Authentication, Firestore, Cloud Functions, FCM)
- **State Management**: BLoC Pattern
- **Local Storage**: SharedPreferences, flutter_secure_storage

## Cài đặt

### Yêu cầu
- Flutter SDK (>=3.0.0)
- Dart SDK
- Firebase project
- Android Studio / VS Code

### Các bước cài đặt

1. **Clone repository và cài đặt dependencies:**
```bash
flutter pub get
```

2. **Cấu hình Firebase:**

   - Tạo một Firebase project tại [Firebase Console](https://console.firebase.google.com/)
   - Thêm ứng dụng Android vào Firebase project
   - Tải file `google-services.json` và đặt vào `android/app/`
   - (Nếu cần iOS) Thêm ứng dụng iOS và đặt `GoogleService-Info.plist` vào `ios/Runner/`

3. **Bật các dịch vụ Firebase:**
   - Authentication (Email/Password, Google Sign-In)
   - Cloud Firestore
   - Cloud Functions (nếu cần)
   - Cloud Messaging (cho notifications)

4. **Chạy ứng dụng:**
```bash
flutter run
```

## Cấu trúc dự án

```
lib/
├── core/
│   ├── di/                 # Dependency Injection
│   ├── error/              # Error handling
│   ├── models/             # Data models
│   ├── theme/              # App theme
│   └── usecases/           # Base use case
├── features/
│   ├── auth/               # Module 1: Authentication
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── task/               # Module 2: Task Management
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── gamification/       # Module 3: Gamification
│       ├── data/
│       ├── domain/
│       └── presentation/
└── main.dart
```

## Tính năng chính

### Module 1: Authentication & UX
- Đăng ký/Đăng nhập với email và mật khẩu
- Đăng nhập với Google (sắp có)
- Quên mật khẩu
- Quản lý profile người dùng

### Module 2: Task Management & Focus Mode
- CRUD cho danh sách và công việc
- Đặt mức độ ưu tiên
- Đặt ngày hết hạn và nhắc nhở
- Công việc con (subtasks)
- Chế độ tập trung Pomodoro

### Module 3: Gamification & Analytics
- Hệ thống điểm thưởng (XP)
- Cấp độ người dùng
- Huy hiệu thành tích
- Chuỗi hoàn thành (streaks)
- Thống kê và biểu đồ

## Lưu ý

- Đảm bảo bạn đã cấu hình Firebase đúng cách trước khi chạy ứng dụng
- File `google-services.json` là bắt buộc cho Android
- Kiểm tra quyền Internet trong `AndroidManifest.xml`

## Tác giả

Nhóm phát triển Todo List Application

## Giấy phép

MIT License

