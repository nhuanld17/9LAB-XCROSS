# 🎓 Flutter Labs — 9 Projects

Bộ 9 bài thực hành Flutter, đi từ widget tĩnh cơ bản đến gọi REST API có xác thực.
Toàn bộ dùng chung **Dart SDK `^3.12.0`** và đã được nâng lên phiên bản thư viện mới nhất.

---

## 📑 Mục lục

| # | Lab | Chủ đề | Widget chính | Thư viện ngoài |
|:-:|-----|--------|--------------|----------------|
| 1 | [Lab01](#lab01--i-am-rich) | I Am Rich | `StatelessWidget` | — |
| 2 | [Lab02](#lab02--micard) | MiCard — danh thiếp | `StatelessWidget` | — |
| 3 | [Lab03](#lab03--dicee) | Dicee — xúc xắc | `StatefulWidget` | — |
| 4 | [Lab04](#lab04--magic-8-ball) | Magic 8 Ball | `StatefulWidget` | — |
| 5 | [Lab05](#lab05--xylophone) | Xylophone — phát âm thanh | `StatefulWidget` | `audioplayers` |
| 6 | [Lab06](#lab06--quizzler) | Quizzler — trắc nghiệm | `StatefulWidget` + model | — |
| 7 | [Lab07](#lab07--destini) | Destini — truyện rẽ nhánh | `StatefulWidget` | — |
| 8 | [Lab08](#lab08--bmi-calculator) | BMI Calculator | `StatefulWidget` + `TextField` | — |
| 9 | [Lab09](#lab09--clima) | Clima — thời tiết | `StatefulWidget` + service | `http`, `flutter_dotenv` |

---

## 🚀 Bắt đầu

### Yêu cầu

- **Flutter** ≥ 3.44 (khuyến nghị stable mới nhất — xem [phiên bản hiện tại](https://docs.flutter.dev/release/archive))
- **Dart** ≥ 3.12
- Android Studio / VS Code có extension Flutter

Kiểm tra môi trường:

```bash
flutter --version
flutter doctor
```

### Chạy một lab

Mỗi lab là **một project Flutter độc lập**, không có workspace chung:

```bash
cd Lab03              # hoặc Lab01, Lab02, ...
flutter pub get       # cài dependencies
flutter run           # chạy trên thiết bị/emulator
```

> ⚠️ **Lab09 cần thêm bước cấu hình** — xem [hướng dẫn riêng](#lab09--clima).

### Danh sách lệnh hữu ích

| Lệnh | Tác dụng |
|------|----------|
| `flutter pub get` | Cài đặt dependencies |
| `flutter analyze` | Kiểm tra lỗi tĩnh |
| `flutter run` | Chạy ở chế độ debug |
| `flutter build apk --release` | Đóng gói APK |
| `flutter clean` | Xoá build cache khi lỗi lạ |

---

## 📦 Phiên bản thư viện

Tất cả 9 lab dùng chung bộ phiên bản đã đồng bộ:

| Package | Phiên bản | Dùng ở |
|---------|-----------|--------|
| `flutter` (SDK) | Dart `^3.12.0` | 9/9 lab |
| `cupertino_icons` | `^2.0.0` | 9/9 lab |
| `flutter_lints` | `^6.0.0` | 9/9 lab |
| `audioplayers` | `^6.8.1` | Lab05 |
| `http` | `^1.6.0` | Lab09 |
| `flutter_dotenv` | `^6.0.2` | Lab09 |

<details>
<summary>📌 Ghi chú nâng cấp — các thay đổi phá vỡ tương thích</summary>

<br>

Các bản nâng cấp lớn đã kéo theo sửa code, không chỉ đổi số phiên bản:

- **`audioplayers` 0.20 → 6.x** — lớp `AudioCache` **bị loại bỏ hoàn toàn**. Lab05 đã chuyển sang `AssetSource`, và `AssetSource` tự thêm tiền tố `assets/` nên đường dẫn không được lặp lại tiền tố đó.
  Yêu cầu nền tảng mới: **Java 17**, AGP ≥ 8.6, Kotlin 2.0, `minSdk` ≥ 23.
- **`flutter_dotenv` 5.x → 6.x** — `testLoad()` đổi tên thành `loadFromString()`; `clean()` giờ reset cả trạng thái khởi tạo. Code hiện tại chỉ dùng `load()` và `env[]` nên không bị ảnh hưởng.
- **`http` 0.13 → 1.x** — API `get()` giữ nguyên, nhưng vượt qua mốc 1.0 nên cần kiểm tra lại nếu mở rộng thêm.

</details>

---

## 🔬 Chi tiết từng lab

### Lab01 — I Am Rich

App tối giản: hiển thị một viên kim cương trên nền vàng.

- **Package:** `lab_01_iamrich` · **File:** `lib/main.dart`
- **Asset:** `images/diamond.png`
- **Kiến thức:** `MaterialApp` → `Scaffold` → `AppBar` + `Center`/`Column`, `AssetImage`

---

### Lab02 — MiCard

Danh thiếp cá nhân: ảnh đại diện tròn, họ tên, chức danh, số điện thoại và email.

- **Package:** `lab02_micard_flutter` · **File:** `lib/main.dart`
- **Asset:** `images/profile_picture.png`
- **Kiến thức:** `CircleAvatar`, `Card` + `ListTile`, `Padding`, `TextStyle` với font tuỳ chỉnh

> `CircleAvatar` dùng `BoxFit.cover` nên **tự cắt ảnh cho vừa khung tròn, không làm méo ảnh** — không cần crop thủ công.

---

### Lab03 — Dicee

Xúc xắc ngẫu nhiên: bấm nút để đổ lại, ra ngẫu nhiên từ 1 đến 6.

- **Package:** `lab03_dice`
- **File:** `lib/main.dart`, `lib/dice_roller.dart`, `lib/GradientContainer.dart`
- **Asset:** `images/dice_1.png` … `dice_6.png`
- **Kiến thức:** `StatefulWidget`, `setState`, `Random().nextInt(6) + 1`, tách widget ra nhiều file, `LinearGradient`

---

### Lab04 — Magic 8 Ball

Quả cầu tiên tri: bấm vào quả bóng để nhận câu trả lời ngẫu nhiên.

- **Package:** `lab04_magic_balls` · **File:** `lib/main.dart`
- **Asset:** `images/ball1.png` … `ball5.png`
- **Kiến thức:** `StatefulWidget` bọc trong `StatelessWidget`, `TextButton` bao quanh `Image.asset`

---

### Lab05 — Xylophone

Đàn xylophone 7 phím, mỗi phím phát một nốt nhạc.

- **Package:** `lab05_xylophone` · **File:** `lib/main.dart`
- **Asset:** `assets/note1.wav` … `note7.wav`
- **Kiến thức:** phát audio từ asset với `audioplayers`, `Expanded` + `Column` để chia đều màn hình, vòng đời `dispose()`

```dart
final AudioPlayer _player = AudioPlayer();

Future<void> playSound(int soundNumber) async {
  await _player.stop();
  await _player.play(AssetSource('note$soundNumber.wav'));
}
```

> 🐞 **Cần bổ sung asset:** thư mục `assets/` hiện chỉ có **`note1.wav`**, trong khi code gọi `note1` → `note7`. Sáu phím còn lại sẽ **không phát ra âm thanh**. Cần thêm `note2.wav` … `note7.wav` vào `Lab05/assets/`.

---

### Lab06 — Quizzler

Trắc nghiệm đúng/sai, có thanh điểm và lịch sử đúng/sai.

- **Package:** `lab06`
- **File:** `lib/main.dart`, `lib/Question.dart`, `lib/QuestionBank.dart`
- **Kiến thức:** model class, tách dữ liệu khỏi UI, `ElevatedButton`, `List<Icon>` để lưu lịch sử

> 🐞 **Lỗi trên Linux/CI:** `QuestionBank.dart` viết `import 'question.dart'` — chữ `q` thường, trong khi tên file thật là **`Question.dart`**. Windows và macOS không phân biệt hoa/thường nên vẫn chạy, nhưng **build trên Linux hoặc CI sẽ thất bại**. Sửa thành `import 'Question.dart';`.
>
> 💡 **Góp ý logic:** khi hết bộ câu hỏi, `score` bị reset về `0` ngay lập tức nên người chơi không kịp thấy điểm cuối.

---

### Lab07 — Destini

Game truyện rẽ nhánh: mỗi lựa chọn dẫn tới một nhánh truyện khác.

- **Package:** `lab7` · **File:** `lib/main.dart`, `lib/story.dart`
- **Kiến thức:** điều hướng bằng chỉ số mảng, cấu trúc dữ liệu dạng đồ thị

> 🐞 **Hai vấn đề cần sửa:**
>
> 1. **`RangeError` tiềm ẩn** — `storyData` có **10 phần tử** (chỉ số `0`–`9`), nhưng phần tử ở chỉ số `4` có hai `destination` là **`10` và `11`** — cả hai đều **vượt quá mảng**. Hiện tại chưa crash chỉ vì lối vào đó chưa thể chạm tới: từ chỉ số `0` chỉ đi được tới `2`/`3`, nên các chỉ số `1`, `4`, `5` nằm ngoài vùng truy cập được. Chỉ cần sửa lại một `destination` là lỗi sẽ lộ ra ngay.
> 2. **Class `Story` bị khai báo trùng** — định nghĩa ở cả `main.dart` lẫn `story.dart`, trong khi `story.dart` **không được import**. File `story.dart` hiện là mã chết.

---

### Lab08 — BMI Calculator

Tính chỉ số BMI từ chiều cao và cân nặng, kèm phân loại.

- **Package:** `lab08` · **File:** `lib/main.dart`
- **Kiến thức:** `TextEditingController`, `TextField` + `keyboardType`, ép kiểu `double.parse`, phân nhánh điều kiện

| BMI | Phân loại |
|-----|-----------|
| < 18.5 | Underweight |
| 18.5 – 24.9 | Normal weight |
| 25 – 29.9 | Overweight |
| ≥ 30 | Obese |

---

### Lab09 — Clima

Tra cứu thời tiết theo tên thành phố qua OpenWeatherMap API.

- **Package:** `lab_09` · **File:** `lib/main.dart`, `lib/weather_service.dart`
- **Kiến thức:** gọi REST API, `Future`/`async`/`await`, xử lý trạng thái loading & lỗi, quản lý bí mật bằng `.env`, tách tầng service

#### ⚙️ Cấu hình bắt buộc

API key **không được commit** vào repo. Làm theo các bước:

```bash
cd Lab09

# 1. Tạo file .env từ mẫu
cp .env.example .env      # Windows: copy .env.example .env

# 2. Mở .env và điền key của bạn
#    API_KEY=your_openweathermap_api_key_here

# 3. Chạy
flutter pub get
flutter run
```

Lấy key miễn phí tại [openweathermap.org/api_keys](https://home.openweathermap.org/api_keys).

<details>
<summary>🔐 Chính sách bảo mật của repo</summary>

<br>

File [`.gitignore`](.gitignore) ở gốc đã chặn sẵn:

```
.env
.env.*
!.env.example
*.keystore
*.jks
key.properties
```

Nghĩa là `.env` thật **không thể bị commit** (đã kiểm chứng bằng `git add --dry-run`), trong khi `.env.example` vẫn được theo dõi để người khác biết cần điền gì.

Nếu bạn từng lộ key ở nơi khác, hãy **thu hồi (rotate)** key đó trên OpenWeatherMap và tạo key mới.

</details>

<details>
<summary>🐞 Lỗi đã biết của package</summary>

<br>

`flutter_dotenv` 6.0.2 có bug đóng gói asset trên **Flutter 3.50.0 / Android** ([issue #145](https://github.com/java-james/flutter_dotenv/issues/145)). Nếu `.env` không load được trên Android dù đã khai báo `assets:` đúng, đó là lỗi của package chứ không phải cấu hình của bạn.

</details>

---

## 🧪 Kiểm thử

> ⚠️ **9/9 lab đang có test mặc định sẽ FAIL.**
>
> Mỗi lab còn file `test/widget_test.dart` do Flutter template sinh ra — đây là bài test "counter increments" giả định app có nút `+` và bộ đếm. Không lab nào có counter, nên toàn bộ sẽ báo lỗi khi chạy `flutter test`.
>
> **Cách xử lý:** xoá file đó đi, hoặc viết lại thành test thật (ví dụ Lab03 kiểm tra số xúc xắc nằm trong 1–6, Lab08 kiểm tra công thức BMI).

---

## 📁 Cấu trúc repo

```
9LAB/
├── .gitignore              # chặn .env và file ký số
├── README.md               # file này
├── Lab01/                  # mỗi lab là 1 project Flutter độc lập
│   ├── lib/                # ← mã nguồn chính
│   ├── images/             # ← asset (nếu có)
│   ├── test/
│   ├── android/  ios/  linux/  macos/  web/  windows/
│   └── pubspec.yaml
├── Lab02/
└── ...  (đến Lab09)
```

Mỗi thư mục nền tảng (`android/`, `ios/`, …) do Flutter template sinh ra. **Chỉ cần quan tâm `lib/`, `images/`/`assets/` và `pubspec.yaml`.**

---

## 🗺️ Lộ trình kiến thức

```
Widget tĩnh          State & tương tác        Kiến trúc & dữ liệu ngoài
──────────           ─────────────────        ────────────────────────
Lab01  Scaffold  →   Lab03  setState      →   Lab06  model class
Lab02  Card      →   Lab04  Random        →   Lab07  đồ thị rẽ nhánh
                 →   Lab05  audio         →   Lab08  TextField + parse
                                          →   Lab09  REST API + .env
```

---

## ✅ Việc cần làm

Các vấn đề đã phát hiện nhưng **chưa sửa**:

- [ ] **Lab05** — thêm `note2.wav` … `note7.wav` vào `assets/`
- [ ] **Lab06** — sửa `import 'question.dart'` → `'Question.dart'`
- [ ] **Lab07** — sửa `destination` vượt mảng; gộp class `Story` trùng
- [ ] **Tất cả** — xoá hoặc viết lại `test/widget_test.dart`
- [ ] **Lab09** — thu hồi API key cũ, tạo key mới trong `.env`

<details>
<summary>💅 Góp ý nhỏ khác</summary>

<br>

- **Lab03** — class đặt tên `DuceRoller`, thiếu chữ "i" (đúng ra là `DiceRoller`). Chạy được nhưng nên sửa cho sạch.
- **Lab01** — `SafeArea` đang bọc **bên ngoài** `Scaffold`; muốn tránh tai thỏ/thanh trạng thái đúng cách thì nên đặt `SafeArea` **bên trong** `body`.
- **Lab02** — `FULLSTACK DEVELOPER` là chức danh mẫu của template; sửa cho khớp thực tế nếu cần.

</details>

---

## 📄 Giấy phép

Dự án phục vụ mục đích học tập. Nội dung bài tập dựa trên khoá **The Complete Flutter Development Bootcamp** của London App Brewery.
