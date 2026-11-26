# ผลตรวจ Assignment 04

ทดสอบด้วย Flutter 3.47.0 บน Windows

- `flutter analyze --no-pub` ไม่พบข้อผิดพลาด
- `flutter test --no-pub` ผ่าน 5 รายการ ครอบคลุมสูตร BMI/BMR, จุดเปลี่ยนเกณฑ์ BMI, Splash → About, การสลับแท็บ, การตรวจค่าที่กรอก และการล้างข้อมูล
- ภาพทดสอบที่ 430 × 932 ใช้ตรวจ Splash, About, BMI และ BMR เทียบกับ Figma ปรับให้ตรา SAU และผล BMR อยู่ในพื้นที่ที่เห็นได้บนหน้าจออ้างอิง
- เคสอ้างอิงน้ำหนัก 70 กก. และส่วนสูง 175 ซม. ได้ BMI 22.86 (น้ำหนักสมส่วน) เมื่ออายุ 30 ปี ได้ BMR 1,695.67 สำหรับชาย และ 1,507.13 สำหรับหญิง หน่วย kcal/day
- สร้างเว็บด้วย `flutter build web --no-pub --no-wasm-dry-run` และ Android APK ด้วย `flutter build apk --debug --no-pub` สำเร็จ
- มีโครงโปรเจ็กต์ iOS สำหรับนำไปเปิดด้วย Xcode การตรวจขนาดอ้างอิงใช้ Flutter widget test บน Windows
