# AI Usage Log

এই প্রকল্পটি OpenCode-এর AI coding agent দিয়ে তৈরি। নিচে AI-কে দেওয়া প্রম্পটগুলো ক্রমানুসারে এক করে লেখা আছে (ব্রিফের deliverable: “All prompts in a file one by one”)।

---

## Prompt 1 — ব্যবহারকারীর মূল অনুরোধ (verbatim)

```
F:\JAVA - 71\App Development\Flutter\product_engineer

first you analysis the Assessment Brief file
then make the actual project on the basis of requirments of assessment.

shompurno project ta shes kore amake final complete report deo, Bangla language e.
Attached file: `C:\Users\B-9\Desktop\Assessment Brief.pdf`
```

---

## Prompt 2 — ব্রিফ বিশ্লেষণের কাজ (agent task)

```
Read C:\Users\B-9\Desktop\Assessment Brief.pdf, extract every requirement
(screens, states, features, stack, folder rules, deliverables) and summarise
them before writing any code.
```

**ফলাফল:**PDF text বের করা হয় (pdf-parse), ৪ পৃষ্ঠার ব্রিফ থেকে স্ক্রিন, Loading/Empty/Error states, mock API endpoints, optimistic rollback, persistence, stack rules ও deliverables চিহ্নিত করা হয়।

---

## Prompt 3 — প্রকল্প বাস্তবায়নের কাজ (agent task)

```
Build the complete Flutter app in F:\JAVA - 71\App Development\Flutter\product_engineer
following the brief: Flutter/Dart 3, flutter_riverpod + riverpod_annotation codegen,
go_router, dio, freezed, easy_localization (en/bn), feature folders
features/notices/{data,domain,presentation}, theme tokens, light/dark,
mock JSON with 12 notices, debug fail switches, optimistic mark-as-read with
rollback and double-tap protection, pull-to-refresh, skeletons, empty/error
views, local persistence of read flags, screenshots and a 30-second recording.
```

**ফলাফল:** core + data + domain + presentation layers তৈরি; codegen চালানো; `flutter analyze` clean; 7 টি টেস্ট পাস; web build success; ১০টি স্ক্রিনশট ও ২৯.৩৫ সেকেন্ডের ভিডিও তৈরি।

---

## Prompt 4 — যাচাই ও ডকুমেন্টেশন (agent task)

```
Verify loading (5s skeleton), empty, error+retry, save-failure rollback,
mark-all, category filter, language toggle, light/dark theme and read-state
persistence after restart. Then write README.md and this AI usage log, and
create three meaningful git commits.
```

**ফলাফল:** সব অবস্থা ব্রাউজারে যাচাই করা হয়; কোল্ড-স্টার্টে read flag প্রয়োগের একটি বাগ (`applyReadFlags` আগে `ensureLoaded()` না করা) ধরে ঠিক করা হয়; README, log, screenshots ও git commits সম্পন্ন।

---

## Prompt 5 — সম্পূর্ণ পুনঃবিশ্লেষণ অনুরোধ (verbatim)

```
ekhon full project ti punoreai shompurno rupe analysis koro,
kothao kono bug ase ki na?
kothao kono error ase ki na?
kothao kono hard coded kora ase ki na?
pdf er shokol requirment purno koreso ki na?
kono kicu miss hoyese ki na?

e shokol kicu solve kore final report dibe,
green signal....
```

**ফলাফল:** পুরো কোডবেস পুনরায় পর্যালোচনা করা হয় এবং নিচের সমস্যাগুলো ধরে ঠিক করা হয়:
- read-state persistence: `applyReadFlags` আগে `ensureLoaded()` অপেক্ষা করত না;
- rollback: `!read` এর বদলে আগের `isRead` মান ফিরিয়ে আনা;
- swipe-এর পর দ্রুত Undo চাপলে pending save-এর কারণে অনুরোধটি বাদ পড়ত — এখন `undoRead` pending save-এর জন্য অপেক্ষা করে;
- mark-all চলাকালীন pending save থাকলে সেটিও guard করা;
- adapter-এ hard-coded `server_time` — এখন JSON asset থেকে;
- Empty state আলাদাভাবে দেখানোর debug switch (`Return an empty feed`) যোগ;
- বাংলায় ইংরেজি অঙ্কের বদলে বাংলা অঙ্ক (`intl`);
- `clearFilters` localization key, theme icon per mode, debug sheet scrollable;
- `dart format` প্রয়োগ, app display name ও web title, README requirements checklist।

## Prompt 6 — বাংলা localization exception ও GitHub publish (verbatim, সংক্ষিপ্ত)

```
ami ekjon bangali hoye jodi language change kore bangla language app ti use ad dekhte chai
tokhon amon exception dile kivabe kaj korbo?

egulo solve koro ar ami tumake amar git hub url diye dicci, tumi amar git hub e new repository
create koro perfectly shundor description likhe ei project ta upload kore deo, then live link
create kore oi link ta amar lagbe.

https://github.com/talhaj-26
```

সাথে Flutter-এর runtime warning:
`This application's locale, bn, is not supported by all of its localization delegates.`

**ফলাফল:**
- `flutter_localizations` + `cupertino_ui` যোগ করে `GlobalMaterialLocalizations`, `GlobalWidgetsLocalizations`, `GlobalCupertinoLocalizations` delegate যুক্ত করা হয় (easy_localization-এর default delegate শুধু ইংরেজি সমর্থন করত);
- `test/localization_test.dart`-এ en/bn-এর জন্য regression test;
- GitHub-এ `talhaj-26/notice-board` রিপো তৈরি, প্রজেক্ট পুশ, `gh-pages`-এ web build ডিপ্লয় ও GitHub Pages চালু;
- লাইভ লিংক: https://talhaj-26.github.io/notice-board/

### মন্তব্য

বাস্তব ব্যবহারকারীর পক্ষ থেকে **Prompt 1** ও **Prompt 5** এসেছে। Prompt 2–4 হলো সেই একই অনুরোধ পূরণের জন্য agent-এর অভ্যন্তরীণ কাজের নির্দেশনা, স্বচ্ছতার জন্য এখানে লেখা হলো। কোনো বাহ্যিক AI API/key ব্যবহার করা হয়নি; সব কাজ agent নিজেই করেছে।
