# Notice Board — Notice 101 Assessment

Flutter-এ তৈরি একটি ছোট **নোটিশ বোর্ড** অ্যাপ। শিক্ষার্থীরা নোটिश দেখবে, অপঠিত নোটিশ সহজে চেনা যাবে, কোনো নোটিশে ট্যাপ করলে সেটি **সেই জায়গাতেই খুলে যাবে** এবং সাথে সাথে পড়া হিসেবে চিহ্নিত হবে। সংরক্ষণ ব্যর্থ হলে পরিবর্তন **ভদ্রভাবে ফিরিয়ে আনা হবে** এবং Retry সহ একটি snackbar দেখানো হবে।

সম্পূর্ণ AI usage log: [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md) ⭐

---

## ১। কীভাবে চালাবেন

```bash
cd product_engineer
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed + riverpod codegen
flutter run
```

Flutter 3.50.1 / Dart 3.14 (stable) দিয়ে তৈরি।

যাচাই:

```bash
flutter analyze     # No issues found
flutter test        # 7 tests passed
flutter build web --release
```

---

## ২। প্রকল্প গঠন

```
lib/
  main.dart                     # EasyLocalization + ProviderScope
  app.dart                      # MaterialApp.router + GoRouter + ThemeMode
  core/
    constants.dart              # API delay, storage key
    debug/debug_settings.dart    # এক-বারের জন্য ব্যর্থতা / অফলাইন / ৫ সেকেন্ড সুইচ
    network/mock_notices_adapter.dart  # Dio HttpClientAdapter (JSON asset)
    storage/read_state_storage.dart    # SharedPreferences (শুধু read flags)
    theme/                       # palette, spacing, light/dark ThemeData, ThemeMode notifier
  features/notices/
    domain/                     # entity, enum, failure, repository interface (কোনো Flutter/Firebase নেই)
    data/                       # freezed+json model, Dio data source, repository impl
    presentation/               # riverpod providers/controller, screens, widgets
assets/
  data/notices.json             # 12টি দ্বিভাষিক নোটিশ
  lang/en.json, lang/bn.json    # সব user-visible টেক্সট
screenshots/                    # সব স্ক্রিন + ২৯ সেকেন্ডের ভিডিও
test/                           # adapter ও asset parity টেস্ট
```

**নিয়ম মেনে চলা হয়েছে:** `presentation/screens` কখনো data layer import করে না; শুধু `domain` + `providers`। data layer-এর সাথে wiring শুধু `presentation/providers/notices_providers.dart`-এ।

---

## ৩। ইন্টারঅ্যাকশন ও অবস্থা

| অবস্থা | কীভাবে দেখবেন |
|---|---|
| **Loading (skeleton)** | 🐛 Demo controls → “Use 5s loading delay” → **Reload notices**। ৫ সেকেন্ড skeleton দেখা যাবে। |
| **Empty** | সব নোটিশ পড়ে নিয়ে **Unread** চিপে ট্যাপ করুন → “You're all caught up”। |
| **Error + Retry** | Demo controls → “Simulate offline” (বা “Fail the next load once”) → Reload notices → “Couldn't load notices” + Retry। সুইচ বন্ধ করে Retry করলে লোড হয়। |
| **Save failed rollback** | Demo controls → “Fail the next save once” → কোনো অপঠিত নোটিশে ট্যাপ করুন → আইটেম আবার অপঠিত হয় + “Couldn't save. Your change was undone.” snackbar → Retry। |
| **Dark / Light** | App bar-এর 🌗 আইকন (System → Light → Dark)। |
| **বাংলা / English** | App bar-এর 🌐 আইকন। |
| **Category filter** | Classes / Exams / General চিপ। |
| **Swipe** | কার্ডে সোয়াইপ করলে পড়া/অপঠিত হয়, snackbar থেকে Undo। |

Mock API-র স্বাভাবিক বিলম্ব **~০.৫ সেকেন্ড** (brief-এর “about half a second”)। ব্রিফের অন্য জায়গায় ৫ সেকেন্ডের কথা বলায় সেটি একটি debug switch হিসেবে রাখা হয়েছে, যাতে skeleton ৫ সেকেন্ড যাচাই করা যায়। বাস্তব ইন্টারনেট না থাকলে mock API কাজ করে, তাই “offline” একটি deterministic switch দিয়ে সিমুলেট করা হয়েছে।

---

## ৪। প্রধান সিদ্ধান্ত

- **Dio mock adapter**: `*HttpClientAdapter` ইমপ্লিমেন্ট করে `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, `POST /notices/read-all` (এবং bonus হিসেবে `/unread`) সার্ভ করে। কোনো server বা API key নেই।
- **Optimistic UI + rollback**: আগে UI আপডেট, পরে save। ব্যর্থ হলে পুরনো `isRead` ফিরিয়ে আনা হয়। `pendingIds` ও `isMarkingAll` দিয়ে ডবল-ট্যাপ প্রতিরোধ।
- **Read state persistence**: শুধু `id → is_read` map SharedPreferences-এ লেখা হয়; কোল্ড স্টার্টে adapter-এর in-memory flag-এ প্রয়োগ করা হয় (`applyReadFlags` এ `ensureLoaded()` অপেক্ষা করে — এই বাগটি টেস্টের সময় ধরে ঠিক করা হয়েছে)।
- **Riverpod 3 + codegen**: `@riverpod`, `AsyncNotifier`, `freezed`, `json_serializable` — সব generated `.g.dart` / `.freezed.dart` ফাইল রেপোতে আছে।
- **Unread without colour alone**: filled circle + **NEW** ব্যাজ + bold টাইটেল + elevation; পড়া নোটিশ ফিকে হয়ে যায়।
- **No raw errors**: সব failure domain failure-এ রূপান্তরিত হয়ে localised বার্তা হিসেবে দেখানো হয়।
- **Theme tokens**: প্যালেট (#0891B2, #E6F6FA, #0F2530, #E5484D), spacing ও radius এক জায়গায়।

---

## ৫। যা বাদ দেওয়া হয়েছে / কম করা হয়েছে

- আলাদা detail screen নেই — ব্রিফেই “in place” expansion চেয়েছে; `go_router`-এ একটি `/notices` route আছে (এবং `/` → redirect)।
- Real connectivity plugin ব্যবহার করিনি; mock API-র সাথে deterministic offline switch বেশি নির্ভরযোগ্য।
- Attachment chip শুধু তথ্য দেখায়; লিংক খোলার জন্য `url_launcher` যোগ করিনি।
- ছোট 성 демো-র জন্য pagination, search, sort, notifications permission, push service যোগ করিনি।

---

## ৬। আর সময় পেলে যা করা যেতে পারে

- `url_launcher` দিয়ে attachment খোলা।
- Swipe-এ undo history persistent করা এবং আরও accessibility actions যোগ করা।
- Golden test এবং integration test (optimistic rollback) যোগ করা।

---

## ৭। স্ক্রিনশট ও ভিডিও

`assets/../screenshots/` ফোল্ডারে (প্রকল্পের root-এ `screenshots/`):

| ফাইল | অবস্থা |
|---|---|
| `01_notices_list.png` | ডিফল্ট তালিকা (dark) |
| `02_notice_opened.png` | নোটিশ expanded + unread count কমেছে |
| `03_save_failed_rollback.png` | Rollback + Retry snackbar |
| `04_empty_unread.png` | “You're all caught up” |
| `05_loading_skeleton.png` | ৫ সেকেন্ড skeleton |
| `06_error_state.png` | Error + Retry |
| `07_bangla.png` | বাংলা UI |
| `08_light_mode_bangla.png` | Light + বাংলা |
| `09_light_mode_en.png` | Light + English |
| `10_category_filter.png` | Exams category filter |
| `notice_board_demo_final.webm` | ২৯.৩৫ সেকেন্ড, 390×844 স্ক্রিন রেকর্ডিং |

সব স্ক্রিনশট একই 390×844 ফোন ভিউপোর্ট থেকে নেওয়া।

---

## ৮। যাচাই

- `flutter analyze` → **No issues found**
- `flutter test` → **7 tests passed**
- `flutter build web --release` → success
- Git history → 3 meaningful commits
