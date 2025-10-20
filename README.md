# 📱 Job Gate - منصة التوظيف والتطوير المهني

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=flat-square&logo=dart)
![Clean Architecture](https://img.shields.io/badge/Architecture-Clean-green?style=flat-square)
![BLoC](https://img.shields.io/badge/State-BLoC-blue?style=flat-square)

**منصة متكاملة تربط الباحثين عن عمل بالفرص الوظيفية والدورات التدريبية**

[المميزات](#-المميزات) • [التقنيات](#-التقنيات-المستخدمة) • [البدء](#-البدء-السريع) • [الحالة](#-حالة-المشروع)

</div>

---

## 📋 نظرة عامة

**Job Gate** هو تطبيق توظيف شامل مبني بـ Flutter يوفر منصة متكاملة للباحثين عن عمل وأصحاب العمل. التطبيق مبني باستخدام **Clean Architecture** و **BLoC Pattern** لضمان كود نظيف وقابل للصيانة والتوسع.

### 🎯 الهدف
ربط الباحثين عن عمل بالفرص الوظيفية المناسبة، مع توفير دورات تدريبية واستشارات مهنية لتطوير مهاراتهم.

---

## ✨ المميزات

### 🔐 المصادقة (Auth)
- ✅ تسجيل الدخول (Login)
- ✅ إنشاء حساب (Register)
- ✅ اختيار الدور (باحث عن عمل، صاحب عمل، استشاري)
- ✅ حفظ Token في Secure Storage
- ✅ تسجيل الخروج (Logout)

### 💼 الوظائف (Jobs)
- ✅ عرض قائمة الوظائف
- ✅ البحث والتصفية (Search & Filter)
- ✅ تفاصيل الوظيفة
- ✅ التقديم على وظيفة
- ✅ حفظ الوظائف المفضلة
- ✅ تتبع الوظائف المقدم عليها

### 📚 الدورات (Courses)
- ✅ عرض قائمة الدورات
- ✅ تفاصيل الدورة
- ✅ التسجيل في دورة
- ✅ تتبع التقدم

### 👥 الاستشارات (Consultations)
- 🟨 Coming Soon (الميزة الكاملة جاهزة ومعلقة)

### 👤 الملف الشخصي (Profile)
- ✅ عرض بيانات المستخدم
- ✅ تعديل الملف الشخصي
- ✅ تسجيل الخروج

### 🎨 التصميم
- ✅ واجهة احترافية ونظيفة
- ✅ دعم الوضع الداكن (Dark Mode)
- ✅ دعم اللغة العربية (RTL)
- ✅ Animations سلسة
- ✅ Notification Badges

---

## 🏗️ المعمارية

### Clean Architecture
المشروع مقسم إلى 3 طبقات رئيسية:

```
📦 Domain Layer (طبقة المنطق)
├── Entities (الكيانات)
├── Repositories (الواجهات)
└── UseCases (حالات الاستخدام)

📦 Data Layer (طبقة البيانات)
├── Models (النماذج - Freezed)
├── DataSources (مصادر البيانات)
└── Repositories (التنفيذ)

📦 Presentation Layer (طبقة العرض)
├── BLoCs (إدارة الحالة)
├── Pages (الصفحات)
└── Widgets (المكونات)
```

### هيكل المشروع

```
lib/
├── core/
│   ├── constants/      # API, Storage, App Constants
│   ├── error/          # Exceptions & Failures
│   ├── network/        # DioClient, NetworkInfo
│   ├── theme/          # Colors, TextStyles, Theme
│   ├── utils/          # Validators, Formatters, Helpers, Extensions
│   ├── widgets/        # Shared Widgets
│   └── animations/     # Page Transitions
│
├── features/
│   ├── auth/           # ✅ المصادقة
│   ├── jobs/           # ✅ الوظائف
│   ├── courses/        # ✅ الدورات
│   ├── consultations/  # 🟨 الاستشارات (Coming Soon)
│   └── profile/        # ✅ الملف الشخصي
│
├── layout/
│   └── main_layout.dart    # التنقل الرئيسي
│
├── injection_container.dart
├── app.dart
└── main.dart
```

## 🎨 الهوية البصرية

### الألوان
| اللون | Hex | الاستخدام |
|-------|-----|----------|
| Primary | `#0052CC` | الأزرار، العناوين |
| Accent | `#36B37E` | النجاح، التأكيد |
| Background | `#F4F5F7` | الخلفية |
| Text | `#172B4D` | النصوص |
| Error | `#FF5630` | الأخطاء |

### الخطوط
- **العربية**: Cairo
- **الإنجليزية**: Poppins

## 🛠️ التقنيات المستخدمة

| الفئة | الحزمة | الإصدار |
|-------|--------|--------|
| **State Management** | flutter_bloc | ^8.1.3 |
| **Dependency Injection** | get_it | ^7.6.4 |
| **Networking** | dio | ^5.4.0 |
| **Code Generation** | freezed | ^2.4.6 |
| **JSON** | json_serializable | ^6.7.1 |
| **Secure Storage** | flutter_secure_storage | ^9.0.0 |
| **Local Storage** | shared_preferences | ^2.2.2 |
| **Functional Programming** | dartz | ^0.10.1 |
| **Fonts** | google_fonts | ^6.1.0 |
| **Validation** | formz | ^0.6.1 |

## 🚀 البدء السريع

### المتطلبات
- Flutter SDK: ≥3.8.1
- Dart SDK: ≥3.8.1

### التثبيت

```bash
# 1. استنساخ المشروع
git clone <repository-url>
cd jobgatev1

# 2. تثبيت الحزم
flutter pub get

# 3. توليد الملفات (Freezed & JSON)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. تشغيل التطبيق
flutter run
```

## 📦 البناء للإنتاج

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 🔧 الإعدادات

### تكوين API
قم بتحديث `lib/core/constants/api_constants.dart`:
```dart
static const String baseUrl = 'https://api.jobgate.com';
```

## 📊 حالة المشروع

### ✅ مكتمل (100%)
- [x] Core Setup (البنية الأساسية)
- [x] Clean Architecture
- [x] Theme & UI Components
- [x] Auth Feature (Login, Register, Logout)
- [x] Jobs Feature (List, Details, Apply)
- [x] Courses Feature (List, Details, Enroll)
- [x] Profile Feature (View, Edit)
- [x] Main Layout (Dynamic Navigation)
- [x] Mock Data Integration

### 🟨 قيد التطوير
- [ ] Consultations Feature (جاهزة ومعلقة)
- [ ] Backend API Integration
- [ ] Push Notifications
- [ ] File Upload (CV, Images)

### 📋 المخطط
- [ ] Employer Dashboard
- [ ] Admin Panel
- [ ] AI Assistant
- [ ] Multi-language Support
- [ ] Unit & Widget Tests

## 🔌 Backend Integration

### المطلوب من الـ Backend:

#### Authentication APIs
- `POST /api/auth/register`
- `POST /api/auth/login`
- `POST /api/auth/logout`
- `POST /api/auth/refresh-token`

#### Jobs APIs
- `GET /api/jobs` (مع Filters)
- `GET /api/jobs/{id}`
- `POST /api/jobs/{id}/apply`
- `POST /api/jobs/{id}/save`
- `GET /api/jobs/saved`
- `GET /api/jobs/applied`

#### Courses APIs
- `GET /api/courses`
- `GET /api/courses/{id}`
- `POST /api/courses/{id}/enroll`
- `GET /api/courses/enrolled`

#### Profile APIs
- `GET /api/profile`
- `PUT /api/profile`

**للتفاصيل الكاملة:** راجع `BACKEND_REQUIREMENTS_REPORT.md`

---

## 📝 الملاحظات

- التطبيق يستخدم **Mock Data** حالياً من `assets/mock/`
- جميع الـ API Calls جاهزة ومعلقة في الكود
- عند جاهزية الـ Backend، سيتم تفعيل الكود الحقيقي
- الـ Token Management جاهز (Secure Storage)

---

## 👥 الفريق

**Frontend Developer** - Flutter/Dart

---

## 📞 التواصل

للاستفسارات والدعم الفني، يرجى التواصل عبر:
- 📧 Email: support@jobgate.com
- 🌐 Website: https://jobgate.com

---

<div align="center">

**صُنع بـ ❤️ باستخدام Flutter**

![Flutter](https://img.shields.io/badge/Made%20with-Flutter-02569B?style=for-the-badge&logo=flutter)

</div>
