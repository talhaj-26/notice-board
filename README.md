# Notice Board — Notice 101 Assessment

<img src="assets/icon/app_icon.png" width="96" height="96" alt="Notice Board app icon">

> **Live demo:** https://talhaj-26.github.io/notice-board/
> **Repository:** https://github.com/talhaj-26/notice-board

Flutter-এ তৈরি একটি ছোট **নোটিশ বোর্ড** অ্যাপ। শিক্ষার্থীরা নোটিশ দেখবে, অপঠিত নোটিশ সহজে চেনা যাবে, কোনো নোটিশে ট্যাপ করলে সেটি **সেই জায়গাতেই খুলে যাবে** এবং সাথে সাথে পড়া হিসেবে চিহ্নিত হবে। সংরক্ষণ ব্যর্থ হলে পরিবর্তন **ভদ্রভাবে ফিরিয়ে আনা হবে** এবং Retry সহ একটি snackbar দেখানো হবে।

সম্পূর্ণ AI usage log আলাদা ফাইলেও আছে: [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md)

---

## ১। কীভাবে চালাবেন

```bash
cd product_engineer
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed + riverpod codegen
flutter run
```

Flutter 3.50.1 / Dart 3.14 (stable) দিয়ে তৈরি। ওয়েবে দেখতে: `flutter run -d chrome`।

যাচাই:

```bash
flutter analyze     # No issues found
flutter test        # 14 tests passed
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
    debug/debug_settings.dart   # এক-বারের ব্যর্থতা / অফলাইন / ৫ সেকেন্ড / খালি ফিড
    l10n/count_format.dart      # লোকেল-সচেতন সংখ্যা (৭ vs 7)
    network/mock_notices_adapter.dart  # Dio HttpClientAdapter (JSON asset)
    storage/read_state_storage.dart    # SharedPreferences (শুধু read flags)
    theme/                       # palette, spacing, light/dark ThemeData, ThemeMode notifier
  features/notices/
    domain/                     # entity, enum, failure, repository interface
    data/                       # freezed+json model, Dio data source, repository impl
    presentation/               # riverpod providers/controller, screens, widgets
assets/
  data/notices.json             # 12টি দ্বিভাষিক নোটিশ
  lang/en.json, lang/bn.json    # সব user-visible টেক্সট
screenshots/                    # সব স্ক্রিন + ২৯ সেকেন্ডের ভিডিও
test/                           # adapter, controller (rollback/undo) ও asset parity টেস্ট
```

**নিয়ম মেনে চলা হয়েছে:** `presentation/screens` কখনো data layer import করে না; শুধু `domain` + `providers`। data layer-এর সাথে wiring শুধু `presentation/providers/notices_providers.dart`-এ।

---

## ৩। ইন্টারঅ্যাকশন ও অবস্থা

App bar-এর **🐛 Demo controls** থেকে:

| অবস্থা | কীভাবে দেখবেন |
|---|---|
| **Loading (skeleton)** | “Use 5s loading delay” চালু → **Reload notices**। ৫ সেকেন্ড skeleton দেখা যাবে। |
| **Empty** | “Return an empty feed” চালু → **Reload notices** → “No notices yet”। অথবা সব পড়ে **Unread** চিপ → “You're all caught up”। |
| **Error + Retry** | “Simulate offline” (বা “Fail the next load once”) → Reload notices → “Couldn't load notices” + Retry। সুইচ বন্ধ করে Retry করলে লোড হয়। |
| **Save failed rollback** | “Fail the next save once” → কোনো অপঠিত নোটিশে ট্যাপ (বা swipe/mark-all) → আইটেম আবার অপঠিত + “Couldn't save. Your change was undone.” + Retry। |
| **Dark / Light** | App bar-এর 🌗 আইকন (System → Light → Dark)। |
| **বাংলা / English** | App bar-এর 🌐 আইকন। বাংলায় সংখ্যাও বাংলা অঙ্কে দেখায় (৭)। |
| **Category filter** | Classes / Exams / General চিপ। |
| **Swipe** | কার্ডে সোয়াইপ → পড়া/অপঠিত + Undo (pending save শেষ হওয়া পর্যন্ত অপেক্ষা করে)। |

Mock API-র স্বাভাবিক বিলম্ব **~০.৫ সেকেন্ড** (brief-এর “about half a second”)। ব্রিফের অন্য জায়গায় ৫ সেকেন্ডের কথা বলায় সেটি debug switch হিসেবে রাখা হয়েছে। Mock API ইন্টারনেট ছাড়াই চলে, তাই “offline” একটি deterministic switch দিয়ে সিমুলেট করা হয়েছে।

---

## ৪। Assessment requirements checklist

### Screens
- [x] **Notices** – `NoticesScreen`
- [x] **Notice opened (in place)** – `NoticeCard`-এর `AnimatedSize` expansion (আলাদা detail screen নেই)
- [x] **Save failed (rollback)** – optimistic rollback + Retry snackbar

### States (Loading / Empty / Error)
- [x] Loading skeleton; mock API call সক্রিয়; ৫-সেকেন্ড delay switch দিয়ে যাচাই করা যায়
- [x] Empty state — ফিড খালি হলে, Unread filter-এ “You're all caught up”, category filter-এ “Nothing here”
- [x] Error message + Retry; অফলাইন switch দিয়ে যাচাই; Retry কাজ করে

### UI/UX
- [x] Unread without colour alone (ভরা বৃত্ত + **NEW** ব্যাজ + bold টাইটেল + elevation)
- [x] ট্যাপে in-place open + সাথে সাথে read; unread badge তাৎক্ষণিক কমে
- [x] Failed save rollback + Retry snackbar; কোনো raw error দেখানো হয় না
- [x] Pull to refresh + skeletons
- [x] Unread filter-এর friendly empty view

### Must have
- [x] Repository-এর মাধ্যমে mock API থেকে fetch (Dio mock adapter)
- [x] All / Unread filter chips + unread count badge
- [x] Pull to refresh
- [x] Optimistic mark-as-read (on open) + Mark all read, উভয়ের rollback ও double-tap protection
- [x] ট্যাপে in-place expansion; separate detail screen নেই
- [x] Read state app restart-এর পরও থাকে (SharedPreferences)

### Bonus
- [x] Category filter chips
- [x] Swipe to mark read/unread with Undo
- [x] Attachment chip (লিংকযুক্ত নোটিশে)

### Data
- [x] ১২টি নোটিশ, ইংরেজি ও বাংলা, category/time/read flag (+ ২টি attachment)
- [x] কোনো random error নেই; debug switch পরের load বা save একবার ব্যর্থ করে

### Mock API
- [x] `GET /notices` → `{ server_time, notices }`
- [x] `GET /notices?filter=unread`
- [x] `POST /notices/{id}/read` → `{ id, is_read: true }`
- [x] `POST /notices/read-all` → `{ updated }`
- [x] Read flags mock API-তে memory-তে থাকে; পরের GET নতুন state ফেরত দেয়
- [x] Read flags local storage-এ থাকে; app restart-এ টিকে থাকে

### Stack and rules
- [x] Flutter 3.50.1 (stable) / Dart 3.14
- [x] flutter_riverpod + riverpod_annotation codegen
- [x] go_router (route: `/notices`, `/` → redirect)
- [x] dio
- [x] freezed
- [x] Feature folders: `features/notices/{data,domain,presentation}`
- [x] Screens never import the data layer
- [x] Bangla + English, easy_localization, কোনো hard-coded user text নেই
- [x] Colours ও spacing theme token থেকে; light ও dark mode
- [x] Mock data only; কোনো real API key নেই

### Deliverables
- [x] Git repo, ৪টি meaningful commit
- [x] `flutter analyze` clean
- [x] `dart format` প্রয়োগকৃত
- [x] README: run, key decisions, কী কাটা হয়েছে, আরও সময় পেলে কী
- [x] AI usage log (এই README-এর ৯ নম্বর অংশ + `AI_USAGE_LOG.md`)
- [x] প্রতিটি স্ক্রিনের screenshot একই ফোনে + ২৯.৩৫ সেকেন্ডের recording

---

## ৫। প্রধান সিদ্ধান্ত

- **Dio mock adapter**: `HttpClientAdapter` ইমপ্লিমেন্ট করে চারটি endpoint (এবং bonus `/unread`) সার্ভ করে। কোনো server বা API key নেই; `server_time`ও JSON asset থেকেই আসে।
- **Optimistic UI + rollback**: আগে UI আপডেট, পরে save। ব্যর্থ হলে আগের `isRead` মান ফিরিয়ে আনা হয়, `pendingIds` ও `isMarkingAll` দিয়ে ডবল-ট্যাপ প্রতিরোধ, এবং Undo pending save-এর জন্য অপেক্ষা করে।
- **Read state persistence**: শুধু `id → is_read` map SharedPreferences-এ; কোল্ড স্টার্টে adapter-এর in-memory flag-এ প্রয়োগ। (`applyReadFlags`-এ `ensureLoaded()` অপেক্ষার বাগটি টেস্টের সময় ধরা পড়ে ঠিক করা হয়েছে।)
- **Riverpod 3 + codegen**: `@riverpod`, `AsyncNotifier`, `freezed`, `json_serializable`; generated ফাইলগুলো রেপোতে আছে।
- **Unread without colour alone**: shape + text badge + weight + elevation।
- **No raw errors**: সব failure domain failure-এ রূপান্তরিত হয়ে localised বার্তা হিসেবে দেখায়।
- **Theme tokens**: প্যালেট (#0891B2, #E6F6FA, #0F2530, #E5484D), spacing ও radius এক জায়গায়।
- **`package:material_ui`**: এই Flutter সংস্করণে `flutter/material.dart` deprecated, তাই Material widget-গুলো `material_ui` প্যাকেজ থেকে import করা হয়েছে (একই API)।
- **Testable adapter**: adapter `loadAsset` callback নেয়, তাই টেস্টে `dart:io` দিয়ে একই JSON পড়া যায়।

---

## ৬। যা বাদ দেওয়া হয়েছে / কম করা হয়েছে

- আলাদা detail screen নেই — ব্রিফেই “in place” expansion চেয়েছে।
- Real connectivity plugin ব্যবহার করিনি; mock API-র সাথে deterministic offline switch বেশি নির্ভরযোগ্য।
- Attachment chip শুধু তথ্য দেখায়; লিংক খোলার জন্য `url_launcher` যোগ করিনি।
- ছোট ডেমোর জন্য pagination, search, sort, notifications permission, push service যোগ করিনি।

---

## ৭। আর সময় পেলে যা করা যেতে পারে

- `url_launcher` দিয়ে attachment খোলা।
- Swipe-এ undo history persistent করা এবং আরও accessibility actions যোগ করা।
- Golden test এবং integration test (optimistic rollback) যোগ করা।
- Notification permission + real-time push।

---

## ৮। স্ক্রিনশট ও ভিডিও

প্রকল্পের root-এর `screenshots/` ফোল্ডারে (সব 390×844 ফোন ভিউপোর্ট):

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
| `11_empty_feed.png` | খালি ফিড (Empty state) |
| `12_mark_all_rollback.png` | Mark all read ব্যর্থ → সব ফিরিয়ে আনা |
| `notice_board_demo_final.webm` | ২৯.৩৫ সেকেন্ড, 390×844 screen recording |

---

## ৯। AI Usage Log

এই প্রকল্পটি OpenCode-এর AI coding agent দিয়ে তৈরি। ব্যবহারকারীর পক্ষ থেকে আসা মূল প্রম্পট (verbatim):

```
F:\JAVA - 71\App Development\Flutter\product_engineer

first you analysis the Assessment Brief file
then make the actual project on the basis of requirments of assessment.

shompurno project ta shes kore amake final complete report deo, Bangla language e.
Attached file: `C:\Users\B-9\Desktop\Assessment Brief.pdf`
```

এরপর একই অনুরোধ পূরণে agent-এর কাজের ধাপগুলো: (১) PDF বিশ্লেষণ, (২) Flutter প্রকল্প বাস্তবায়ন, (৩) যাচাই ও ডকুমেন্টেশন, (৪) সম্পূর্ণ পুনঃবিশ্লেষণ ও bug-fix। প্রতিটি ধাপের বিস্তারিত প্রম্পট [`AI_USAGE_LOG.md`](AI_USAGE_LOG.md)-এ আছে।

কোনো বাহ্যিক AI API/key ব্যবহার করা হয়নি।

---

## ১০। ডিপ্লয় (GitHub Pages)

```powershell
# এক কমান্ডে web build + gh-pages-এ publish
.\tool\deploy_web.ps1
```

অথবা হাতে:

```bash
flutter build web --release --base-href /notice-board/
# build/web ফোল্ডার gh-pages ব্রাঞ্চে পুশ করুন (.nojekyll সহ)
```

GitHub রিপো: `https://github.com/talhaj-26/notice-board`
লাইভ সাইট: `https://talhaj-26.github.io/notice-board/`

## ১১। যাচাই

- `flutter analyze` → **No issues found**
- `flutter test` → **14 tests passed** (adapter, controller rollback/undo, asset parity)
- `dart format --set-exit-if-changed` → **পরিবর্তন নেই**
- `flutter build web --release` → success
- Git history → ৪টি meaningful commit
