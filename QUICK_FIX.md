# Hướng dẫn nhanh để chạy Flutter

## Bước 1: Thêm Flutter SDK path vào local.properties

Mở file `local.properties` và thêm dòng sau (thay đường dẫn bằng đường dẫn Flutter SDK của bạn):

```
flutter.sdk=C:\\src\\flutter
```

Hoặc nếu Flutter được cài ở nơi khác, thay bằng đường dẫn đúng.

## Bước 2: Chạy Flutter

Mở terminal trong thư mục dự án và chạy:
```
flutter pub get
flutter run
```

## Hoặc build từ Android Studio

1. Sync Gradle (File > Sync Project with Gradle Files)
2. Chạy app (Run > Run 'app')

Lưu ý: Nếu Flutter chưa được cài đặt, bạn cần:
1. Tải Flutter SDK từ https://flutter.dev
2. Giải nén và thêm vào PATH
3. Chạy `flutter doctor` để kiểm tra

