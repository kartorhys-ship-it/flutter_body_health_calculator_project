# Body ว้าว

Assignment 04 · Body Health Calculator

แอป Flutter ภาษาไทยสำหรับคำนวณดัชนีมวลกาย (BMI) และอัตราการเผาผลาญพลังงานพื้นฐาน (BMR) ตัวแอปเปิดด้วย Splash แล้วไปหน้า About แถบด้านล่างใช้สลับระหว่าง BMI, About และ BMR

## เริ่มใช้งาน

ติดตั้ง Flutter SDK และเตรียม Chrome หรืออุปกรณ์ Android จากนั้นรันจากโฟลเดอร์โปรเจ็กต์

```sh
flutter pub get
flutter run -d chrome
```

ตรวจอุปกรณ์ด้วย `flutter devices` และแทนที่ `chrome` ด้วยรหัสอุปกรณ์เพื่อรันบน Android สำหรับ iOS ต้องใช้ macOS และ Xcode

```sh
flutter analyze
flutter test
flutter build web
```

## โครงสร้าง

- `lib/app/` กำหนดสีและฟอนต์ของแอป
- `lib/features/` เก็บหน้าจอ Splash, Home, About, BMI และ BMR แต่ละเครื่องคำนวณมี `domain/` ของตัวเองสำหรับสูตร Dart
- `lib/shared/widgets/` เก็บเลย์เอาต์เครื่องคำนวณและช่องกรอกที่ทั้งสองฟีเจอร์ประกอบผ่าน constructor และ callback
- `test/` ตรวจสูตร เกณฑ์ BMI และการใช้งานผ่านหน้าจอ
- [ขั้นตอนและจุดตรวจแบบ ICM](workflow/CONTEXT.md) เชื่อมข้อกำหนด ซอร์สโค้ด และผลการตรวจสอบผ่านไฟล์ Markdown ตามลำดับงาน

## อ้างอิง

- [Mockup ใน Figma](https://www.figma.com/design/echDDj4imtfVabmvJ8NuJn/Project---flutter_body_health_calculator_project?node-id=538-4) และรูปประกอบจากไฟล์แนบของ Assignment 04
- [LEGO Architecture in Flutter](https://www.freecodecamp.org/news/how-to-implement-lego-architecture-in-flutter-handbook/)
- [Interpretable Context Methodology](https://arxiv.org/html/2603.16021v2)
- [ฟอนต์ Kanit และสิทธิ์การใช้งาน SIL OFL](assets/fonts/OFL.txt)
