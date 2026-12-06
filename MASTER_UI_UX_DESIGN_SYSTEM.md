# MASTER UI/UX DESIGN SYSTEM — SCHOOL BUS TRACKING SYSTEM

**Source of Truth:** Audited directly from the Phase 1 **SafeRide Parent App** implementation (`lib/` Flutter source + `src/` React/Tailwind v4 web preview).  
**Target Applications:**
1. **Parent App** (Flutter — Mobile)
2. **Bus App** (Flutter — Driver/Conductor Tablet & Phone)
3. **Fleet Manager App** (Flutter — Mobile)
4. **School Dashboard** (Web — Desktop, Laptop, Tablet, Mobile Browser)

> **Accuracy & Audit Policy:** Every hex code, logical pixel (`dp` / `px`), typography value, animation duration, curve, and behavior below is taken directly from the existing Parent App codebase. Any token, control, or behavior not implemented in Phase 1 is explicitly labeled **`Unspecified`** (along with optional cross-app notes clearly marked as *Recommended Extension*).

---

## Table of Contents
1. [Colour System](#1-colour-system)
2. [Typography](#2-typography)
3. [Buttons and Controls](#3-buttons-and-controls)
4. [Cards and Containers](#4-cards-and-containers)
5. [Navigation and Scrolling](#5-navigation-and-scrolling)
6. [Screen Layouts](#6-screen-layouts)
7. [Map Design](#7-map-design)
8. [Status and Notification Design](#8-status-and-notification-design)
9. [Animations and Interactions](#9-animations-and-interactions)
10. [Spacing and Dimensions](#10-spacing-and-dimensions)
11. [Reusable Component Library](#11-reusable-component-library)
12. [Responsive Design](#12-responsive-design)
13. [Technical Design Reference](#13-technical-design-reference)
14. [Quick-Reference Design Tokens (Copy-Paste Ready)](#14-quick-reference-design-tokens-copy-paste-ready)

---

## 1. Colour System

The Parent App supports full **Light Mode** and **Dark Mode** via `AppColorPalette` (`lib/core/theme/app_colors.dart`) and Tailwind `dark:` utilities (`src/index.css` with `@custom-variant dark (&:where(.dark, .dark *));`).

### 1.1 Brand, Surface, Typography & Structural Colours

| Token Name | Light Mode HEX | Dark Mode HEX | Usage Across Applications |
| :--- | :--- | :--- | :--- |
| `primary` | `#173B57` | `#132E47` | Top header & AppBar background, primary filled `ElevatedButton` background (Light), selected stop pill tag, bus number map pill, `SnackBar` background (Light), Web mobile device frame border (`#173B57` / `#1E3A56`), active bottom nav pill/text (Light) |
| `primaryLight` | `#215176` | `#1E4466` | Header avatar & bell button containers, Web header/primary button hover state, Dark mode selected map stop pill & bus pill (`#1E4466` in Web) |
| `primarySoft` | `#EAF0F5` | `#1A334A` | Student/Parent avatar circle fill, Refresh ETA button fill, Edit Stop icon badge, Settings icon container (`Dark Mode` / `NotificationSettings` rows), Light mode active bottom navigation pill background |
| `secondary` | `#2878A5` | `#3A92C2` | Secondary brand accents, `Pickup`/`Drop` blue badge on Home card (`colors.secondary`), `ElevatedButton` background in Dark mode (`#3A92C2`), active `ChoiceChip` fill, selected stop pin fill, bus marker circle (when running), focused input border, `TextButton` label (Light), calendar icon in Month selector, active `AnimatedSwitch` track in Dark mode |
| `secondaryLight` | `#3A92C2` | `#5EB0DE` | Dark mode active bottom nav icon/label, Dark mode `TextButton` text, Dark mode clock/pin/bell/ETA-refreshing accents, Web secondary light accents |
| `secondarySoft` | `#E8F3FA` | `#16324A` | Soft blue icon containers (ETA clock, Selected Stop pin container, Driver/Conductor Call button fill, Call dialog icon box, Notifications icon container in Settings, Bus Started notification tint, Empty state info icon tint), Dark mode active bottom navigation pill background |
| `background` | `#F4F7FA` | `#0B1520` | Root scaffold / screen page background across all screens (`Home`, `Attendance`, `Settings`, `BusDetails`, `StopSelection`, `Notifications`, `NotificationSettings`, `FullScreenMap`) |
| `card` | `#FFFFFF` | `#132232` | Elevated surface for all cards, bottom navigation bar, dropdown menus, dialogs, map wrapper container, `StopSelection` bottom drawer, map control buttons (`94%–96%` alpha on map overlays) |
| `surfaceSubtle` | `#F0F4F8` | `#1A2D42` | Attendance table header strip, `Bus Not Running` badge fill, pending attendance `Drop --` badge fill, `NearStopIntervalSelector` drawer background, unselected `ChoiceChip` fill, `StopSelection` selected-stop summary box, `InputDecorationTheme` fill, Dark mode `SnackBar` & Web Inspector item fill |
| `heading` | `#173B57` | `#E2ECF5` | Section headings (`My Children`, `Preferences`, `More Options`), card titles (`Selected Stop`, `Trip Status`, `Student Status`), ETA metric value (normal), Attendance table column headers, Month selector text, Back/Refresh/Edit icon color, Notification card title (Flutter) |
| `textPrimary` | `#263746` | `#F1F5F9` | Student names, parent name on Settings card, setting row titles, body copy, attendance date & timestamp text, driver/conductor names, unselected chip text |
| `textSecondary` | `#718096` | `#94A3B8` | Subtitles, vehicle registration metadata, grade/section captions, ETA label, school-day counter, inactive bottom navigation icons & labels, `Bus Not Running` badge text, `--` missing timestamps, disabled button text (Light) |
| `textOnDark` | `#FFFFFF` | `#FFFFFF` | Header titles, parent name in Home header, `Pickup`/`Drop` blue badge text, active `ChoiceChip` text, primary button text, error/logout button text, selected stop/bus marker icons & labels |
| `textOnDarkMuted` | `#C5D5E4` | `#B8CCE0` | Time-of-day header greeting (`Good Morning`), header subtitle, AppBar subtitle (`BUS-04`, `For Rahul Sharma · Current: ...`) |
| `border` | `#E2E8F0` | `#24394E` | `1px` card borders, container outlines, `OutlinedButton` border (`1.2px`), disabled `ElevatedButton` fill, unselected `AnimatedSwitch` track, input borders, map control button borders |
| `divider` | `#EDF2F7` | `#1E3246` | `1px` horizontal dividers inside `ChildBusCard`, `TripStatusCard`, `AttendanceTableCard`, `Preferences` card, `More Options` card, and `NotificationSettings` card |
| `shadow` | `#173B57` @ 7% (`0x12173B57`) | `#000000` @ 25% (`0x40000000`) | Flutter `BoxShadow` color for cards, dropdowns, bottom nav, and floating map controls (`blurRadius: 8–16`) |

### 1.2 Web-Only Supplementary Surface & Hover Tokens (from `src/`)

| Token / Usage | Light Mode HEX | Dark Mode HEX | Where Used in Web Preview |
| :--- | :--- | :--- | :--- |
| Desktop outer canvas (`body`) | `#EEF2F6` | `#070E17` | Full-viewport backdrop outside the `412px` mobile preview frame & desktop Inspector card |
| Header button hover | `#28608B` | `#1E4466` (`dark:hover`) | Home avatar button & notification bell hover state |
| Refresh ETA button hover | `#DCE6EF` | `#22425E` | ETA refresh button hover |
| Call button hover | `#D5EAF7` | `#1E4466` | Driver & Conductor call button hover |
| Primary Dark button hover | `#215176` | `#2E7FA9` | Save Stop, Call (Demo), Close buttons in Dark/Light Web |
| Menu row hover | `#F8FAFC` | `#1A2D42` @ 60% | Settings & NotificationSettings tappable rows |
| Logout row hover | `#FEF2F2` @ 60% | `#381A1D` @ 60% | Logout row hover in Settings |
| Logout button hover | `#B91C1C` | `#B91C1C` | Confirm Logout modal primary destructive button hover |
| Web modal body text (Dark) | `#263746` | `#CBD5E1` | Modal description copy in Web `SettingsScreen` |
| Web disabled text (Dark) / parked bus (Dark) | `#718096` | `#64748B` | Disabled Save Stop button text (Dark) & parked bus marker circle (Dark) |
| Web Home `h1` & `Call` modal heading (Dark) | `#173B57` | `#F1F5F9` | Certain Web headings use `#F1F5F9` in Dark mode instead of `#E2ECF5` |

### 1.3 Semantic, Status, Attendance, Bus, Map & Notification Colours

| Domain | State / Token | Foreground (Light / Dark) | Background (Light / Dark) | Border (Light / Dark) | Usage |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Success / Picked / Running** | `success` | `#16A34A` / `#4ADE80` | `#ECFDF5` / `#123225` | `#BBF7D0` / `#1F533C` | `Picked` badge, `Bus Running` badge, `Picked` attendance pill, `studentPicked` notification icon tint |
| **Dropped (Blue Info)** | `dropped` | `#2878A5` / `#60B4E8` | `#EFF6FF` / `#142D44` | `#BFDBFE` / `#234D73` | `Dropped` status badge, `Dropped` attendance pill, `studentDropped` notification icon tint |
| **Warning / Approaching** | `warning` | `#D97706` / `#FBBF24` | `#FFFBEB` / `#332611` | `#FDE68A` / `#5C421A` | `Approaching` badge (`ETA <= 5 min`), Home & BusDetails ETA text when approaching, `No selected stop`, `Map unavailable`, `Tracking unavailable`, `busNearStop` notification tint, Home unread notification counter pill (`#D97706`) |
| **Error / Absent / Destructive** | `error` | `#DC2626` / `#F87171` | `#FEF2F2` / `#381A1D` | `#FECACA` / `#63292F` | `Absent` badge, `Absent` attendance pill, `studentAbsent` notification tint, Settings `Logout` row icon/text, Confirm Logout primary button (`#DC2626` solid fill with `#FFFFFF` text), `Connection error` state icon, form error outline |
| **Bus Not Running** | `neutral` | `#718096` / `#94A3B8` | `#F0F4F8` / `#1A2D42` | `#E2E8F0` / `#24394E` | `Bus Not Running` badge, pending `Drop --` attendance pill, parked map bus circle (`#718096` Light / `#64748B` Web Dark) |
| **Trip Type Tag** | `Pickup` / `Drop` | `#FFFFFF` / `#FFFFFF` | `#2878A5` / `#3A92C2` | None | Blue solid pill on `ChildBusCard` |
| **Notification Unread Card** | `unreadCard` | Title `#173B57` / `#E2ECF5` (Web `#F1F5F9`), dot `#2878A5` / `#5EB0DE` | `#E8F3FA` @ 45% (Flutter) or 55% (Web) / `#16324A` @ 65% | `#2878A5` @ 45% (Flutter) or 35% (Web) / `#3A92C2` @ 50% | Unread cards on `NotificationsScreen` |
| **Notification Read Card** | `readCard` | Title `#173B57` / `#E2ECF5` (Web `#F1F5F9`) | `#FFFFFF` / `#132232` | `#E2E8F0` / `#24394E` | Read cards on `NotificationsScreen` |
| **Navigation Active** | `navActive` | `#173B57` / `#5EB0DE` | `#EAF0F5` / `#16324A` | None | Selected bottom nav icon pill & bold label |
| **Navigation Inactive** | `navInactive` | `#718096` / `#94A3B8` | `transparent` | None | Unselected bottom nav icon & medium label |
| **Disabled Buttons** | `disabled` | `#718096` / `#94A3B8` (Web Dark `#64748B`) | `#E2E8F0` / `#24394E` | None | Disabled `Save Stop` button & disabled `ElevatedButton` |
| **Map Land / Blocks / Parks** | `mapCanvas` | — | Land `#F8FAFC`/`#0F1C2B`, Block `#EAF0F6`/`#16273A`, Park `#E3F2EA`/`#132D2B` | — | Simulated vector map canvas |
| **Map Roads** | `mapRoad` | — | Fill `#FFFFFF` / `#2D455E` | Outline `#D9E2EC` / `#22364C` | Simulated road grid lines |
| **Map Route Line** | `mapRouteLine` | Stroke `#2878A5` / `#4FAEE3` | Under-glow `#2878A5` @ 20–22% / `#4FAEE3` @ 25% | — | Dashed bus path to selected stop |

---

## 2. Typography

### 2.1 Font Families & Numeric Rules

| Platform | Font Family | Weights Used | Numeric Formatting |
| :--- | :--- | :--- | :--- |
| **Flutter (Android / iOS)** | `Unspecified` in `pubspec.yaml` and `AppTextStyles` — falls back to platform system sans-serif (**Roboto** on Android, **SF Pro** on iOS) | `w400` (Regular), `w500` (Medium), `w600` (SemiBold), `w700` (Bold) | `FontFeature.tabularFigures()` applied to `metricValue`, `tabularMeta`, ETAs, vehicle plates, attendance dates/times, and phone numbers |
| **Web Preview (`src/`)** | `"Plus Jakarta Sans", -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif` (Google Fonts `400;500;600;700` in `index.html`) | `400`, `500`, `600`, `700` (`font-normal`, `font-medium`, `font-semibold`, `font-bold`) | `.tabular-nums` (`font-variant-numeric: tabular-nums`) on ETAs, vehicle numbers, notification count badges, attendance dates/times, and phone numbers |

### 2.2 Complete Typography Scale Table

| Style Token (`AppTextStyles`) | Size (dp/px) | Weight | Line Height | Letter Spacing | Colour (Light / Dark) | Usage |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `metricValue` (Default) | `26` | `700` | `1.15` | `-0.5` | `#173B57` / `#E2ECF5` | Large dashboard KPI metrics (note: Bus Details ETA overrides to `22`) |
| `metricValue` (ETA Card Override) | `22` | `700` | `1.15` (`leading-tight`) | `-0.5` | `#173B57` or `#D97706` / `#E2ECF5` or `#FBBF24` | `08 minutes` / `Not Running` inside `_EtaSectionCard` |
| `displayLarge` | `24` | `700` | `1.25` | `-0.4` | `#263746` / `#F1F5F9` | Reserved display hero headline |
| `headerTitle` | `21` (Flutter) / `20` (Web `Home`, `Attendance`, `Settings`) | `700` | `1.25` | `-0.3` (`tracking-tight`) | `#FFFFFF` / `#FFFFFF` | Parent name in Home header; `Attendance History`; `Settings` |
| `headingMedium` | `18` | `700` | `1.30` | `-0.2` | `#173B57` / `#E2ECF5` | `My Children (3)`, `Preferences` (`17px` Web), `More Options` (`17px` Web), `AppBar` title (`18` / `17px` Web) |
| `cardTitle` | `16` | `700` | `1.30` | `0` | `#263746` / `#F1F5F9` | Student names on cards, card headings (`Trip Status`, `Student Status`), parent name in Settings, state card title |
| `AppBar` / Sub-header Title Override | `16.5` (`BusDetails`), `17` (Web `StopSelection`, `Notifications`, `NotificationSettings`), `16` (`FullScreenMap`) | `700` | `1.30` | `0` | `#FFFFFF` / `#FFFFFF` | Pushed route AppBar titles |
| `bodyLarge` | `15` | `500` (`600` in Settings/Switch rows) | `1.45` | `0` | `#263746` / `#F1F5F9` | Settings row titles (`14.5px` Web), notification preference titles, selected stop title (`15`) |
| `buttonLabel` | `15` | `600` | `1.20` | `+0.1` | `#FFFFFF` / `#FFFFFF` (or `#2878A5`/`#5EB0DE` on TextButton) | `ElevatedButton`, `OutlinedButton`, `TextButton`, `Save Stop` |
| `bodyMedium` | `14` | `400` | `1.45` (`leading-relaxed`) | `0` | `#263746` / `#F1F5F9` (Web Dark modals `#CBD5E1`) | Dialog body copy, snackbar text |
| `tabularMeta` | `13` (overrides: `14` Driver/Conductor & Flutter Date, `13.5` Web Date, `16` Home ETA) | `600` (`500` on card vehicle subtitle, `700` on Home ETA) | `1.35` | `0` | `#263746` or `#718096` / `#F1F5F9` or `#94A3B8` | Vehicle plate, bus number, dates, driver/conductor names, phone numbers, Home ETA |
| `bodyMuted` | `13` | `400` | `1.40` | `0` | `#718096` / `#94A3B8` | Empty state descriptions, notification descriptions, loading message, `Student Status` subtitle |
| `headerGreeting` | `13` | `500` | `1.30` | `0` | `#C5D5E4` / `#B8CCE0` | `Good Morning`, header subtitles (`Daily pickup and drop logs by student`) |
| `caption` | `12` (overrides: `11.5` bottom nav & attendance times, `11` Web `ETA` micro-label) | `500` (`600` on section sub-labels) | `1.35` | `0` | `#718096` / `#94A3B8` | Secondary labels, timestamps (`timeAgo`), stop landmarks, preference subtitles |
| `labelBadge` | `12` (compact `11.5`) | `600` | `1.20` | `+0.1` | Semantic fg / `#FFFFFF` | `StatusBadge`, `TripType` pill, `Demo Tracking` badge, interval chips, attendance event chips |
| Map Pin / Micro-Badge Text | `10` (Stop pin label & unread dot count), `9.5` (Bus marker pill) | `700` | `1.10` | `0` | `#FFFFFF` or `#263746` | Stop pin pill tags, bus number map tag, Home notification counter |

---

## 3. Buttons and Controls

All primary interactive controls enforce a **`48×48` logical pixel minimum touch target** (`AppTheme.minTouchTarget = 48.0`), with specific compact exceptions noted below.

| Control | Dimensions (W × H) | Padding | Background (Light / Dark) | Text / Icon Colour (Light / Dark) | Radius & Border | Icon & Font | Pressed / Hover / Disabled / Loading / Animation |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Primary Button (`ElevatedButton`)** | Min `48×48`; `Save Stop` is full width × `50` | `H: 20, V: 14` | `#173B57` / `#3A92C2` | `#FFFFFF` / `#FFFFFF` | Radius `14`, no border (`elevation: 0`) | `15px w600`; optional `18px` leading icon (`Call (Demo)`) | **Hover (Web):** `#215176`/`#2E7FA9`. **Pressed:** InkRipple (`8%`/`14%` alpha) + Web `active:scale-[0.985]`. **Disabled:** bg `#E2E8F0`/`#24394E`, fg `#718096`/`#94A3B8` (Web Dark `#64748B`). **Loading:** Unspecified on buttons |
| **Destructive Primary Button (Logout)** | Min `48×48` (Web `min-h-[44px]`) | `H: 20, V: 12` | `#DC2626` / `#DC2626` | `#FFFFFF` | Radius `14` (Flutter) / `12` (Web) | `15px w600` (Flutter) / `14px w600` (Web) | **Hover (Web):** `#B91C1C`. **Pressed:** InkRipple |
| **Secondary Button (`OutlinedButton`)** | Min `48×48` | `H: 18, V: 12` | `transparent` | `#173B57` / `#F1F5F9` | Radius `14`; border `1.2px` `#E2E8F0`/`#24394E` | `15px w600` | Defined in `AppTheme`; unused directly in Parent App screens (reusable in Bus/Fleet/Web) |
| **Text Button (`TextButton`)** | Min `48×48` (Web `min-h-[44px]`) | `H: 16` | `transparent` (`hover: #F0F4F8`/`#1A2D42`) | `#2878A5` / `#5EB0DE` (AppBar action `#FFFFFF`) | Radius `12` (Web) | `15px w600` (Flutter), `14px w600` (Web dialogs), `12px w600` (`Mark all read`) | **Pressed:** InkRipple / Web `active:scale-[0.96]` on `Mark all read` |
| **Header Avatar & Bell Icon Buttons** | `48×48` fixed | `0` | `#215176` / `#1E4466` | `#FFFFFF` (`border #C5D5E4 @ 40%` on avatar `1.5px`) | Avatar: circle (`50%`); Bell: `14` | Avatar `16px w700`; Bell `24px` Flutter / `20px` Web | **Hover (Web):** `#28608B`/`#1E4466`. **Pressed:** `active:scale-95` (`220ms`). Bell unread badge (`16×16` min) pulses `0.92 ↔ 1.12` (`1200ms`) |
| **Back / Close AppBar Buttons** | `48×48` | `0` | `transparent` (`hover: #215176`/`#1E4466`) | `#FFFFFF` | Radius `12` (`rounded-xl`) | `24px` Flutter default / `20px` Web (`ArrowLeft` / `X`) | **Pressed:** InkRipple / Web `active:scale-95` (or `0.94` on Notifications) |
| **Refresh ETA Icon Button** | `48×48` | `0` | `#EAF0F5` / `#1A334A` | `#173B57` / `#E2ECF5` | Radius `14` | `24px` Flutter / `20px` Web | **Hover (Web):** `#DCE6EF`/`#22425E`. **Disabled/Loading:** `opacity-60` (Web), `onTap: null` (Flutter), icon spins continuously (`700ms` Flutter / CSS `animate-spin` Web) |
| **Driver / Conductor Call Button** | `34×34` (Flutter) / `32×32` (Web) *(Note: compact inline exception < 48dp)* | `0` | `#E8F3FA` / `#16324A` | `#2878A5` / `#5EB0DE` | Radius `10`; border `1px` `#2878A5 @ 35%` (Flutter) or `30%` (Web) / `#3A92C2 @ 40%` | `16px` Flutter / `14px` Web (`Phone`) | **Hover (Web):** `#D5EAF7`/`#1E4466`. **Pressed:** `active:scale-95` (`220ms`) |
| **Map Control & Expand Buttons** | `48×48` (Web expand is `44×44`) | `0` | `#FFFFFF` @ 96% / `#132232` @ 95–96% | `#173B57` / `#E2ECF5` | Radius `12`; border `1px` `#E2E8F0`/`#24394E`; subtle shadow (`elevation: 2` Flutter) | `22px` Flutter / `20px` Web (`Plus`/`Minus`/`LocateFixed`), `16px` Web `Maximize2` | **Hover (Web):** `#F4F7FA`/`#1A2D42`. **Pressed:** `active:scale-95` (`220ms`) |
| **Floating Action Button (FAB)** | `Unspecified` | — | — | — | — | — | Not used in Parent App; map zoom controls and pinned Stop Selection panel serve floating-control roles |
| **Toggle Switch (`_AnimatedPillSwitch`)** | Track `50×30`; Thumb `24×24`; Row min height `56` | Track `3px` inner padding | Active: `#173B57` / `#3A92C2`; Inactive: `#E2E8F0` / `#24394E` | Thumb: `#FFFFFF` with `blur 4, offset (0,1), #000000 @ 15%` | Pill (`radius: 20` / `rounded-full`) | Row leading icon container `38×38` Flutter / `36×36` Web (`radius 10`, icon `20px`) | **Animation:** `200ms`, `Curves.easeOutCubic`, thumb slides `20px` horizontally; row shows `InkWell` / `hover:bg-[#F8FAFC]` |
| **Choice Chips (Stop Chips & Interval Chips)** | Stop chips height `48` Flutter / `40` min Web; Interval chips `min-h-[36px]` Web / Material default Flutter | Interval: `H: 12, V: 6` (Web); Stop: `H: 12, V: 8` (Web) | Selected: `#2878A5` / `#3A92C2`; Unselected: `#F0F4F8` (`Stop`) or `#FFFFFF` (`Interval`) / `#1A2D42` or `#132232` | Selected: `#FFFFFF`; Unselected: `#263746` / `#F1F5F9` | Radius `10` (Interval Web) / `12` (`Stop` Web) / Material `ChoiceChip` default (Flutter); `1px` border | `12px w600` (Interval), `13px w600` (Stop) | **Animation:** Smooth color transition (`transition-colors` / `transition-all`) |
| **Checkboxes & Radio Buttons** | `Unspecified` | — | — | — | — | — | Not used in Parent App Phase 1 (`ChoiceChip` + `DropdownButton` used instead). *Recommended for Bus/School apps:* `radius 6`, `#2878A5`/`#3A92C2` active fill, `48×48` touch wrapper |
| **Dropdown — Student Selector** | Full width; min height `64` (`itemHeight: 56` + `V: 6` padding) | `H: 14, V: 6` (Flutter) / `px-3.5 py-2.5` (Web) | `#FFFFFF` / `#132232` | `#263746` / `#F1F5F9`; subtitle `#718096` / `#94A3B8` | Radius `14`; border `1px` `#E2E8F0`/`#24394E`; shadow `blur 10, y 3` | Avatar `34×34` (`17` radius) Flutter / `36×36` Web; Chevron `24px` Flutter / `20px` Web; `14.5px w700` | Native `DropdownButton` menu (Flutter) / native `<select>` overlay (`opacity-0`, Web) |
| **Date / Month Selector Box** | Inline shrink-wrap width; min height `48` (Flutter) / `44` (Web) | `H: 12` | `#FFFFFF` / `#132232` | `#173B57` / `#E2ECF5` | Radius `12`; border `1px` `#E2E8F0`/`#24394E`; shadow `blur 8, y 2` | Calendar `15px` Flutter / `16px` Web (`#2878A5`/`#5EB0DE`); Text `13px w600`; Chevron `18px`/`16px` | **Animation:** Switches Attendance table via `AnimatedSwitcher` (`240ms`, Flutter) |
| **Search Field (`InputDecorationTheme`)** | `Unspecified` height (defined via padding) | `H: 16, V: 14` | `#F0F4F8` / `#1A2D42` | Label `#718096` / `#94A3B8` | Radius `12`; border `1px` `#E2E8F0`/`#24394E`; focused `1.6px` `#2878A5`/`#3A92C2`; error `1px` `#DC2626`/`#F87171` | `13px` label (`bodyMuted`) | Configured in `AppTheme` for reuse in **Bus App** (student search) and **School Dashboard**; no active search field rendered in Parent App |
| **Bottom Navigation Button** | `Expanded` (`1/3` width) × `66` height | Pill `H: 16` (active) / `10` (inactive), `V: 4` | Active pill `#EAF0F5` / `#16324A`; Inactive `transparent` | Active `#173B57` / `#5EB0DE`; Inactive `#718096` / `#94A3B8` | Pill radius `14` | Icon `23px` Flutter / `22px` Web; Label `11.5px` (`w700` active / `w500` inactive) | **Animation:** Pill width/bg `220ms easeOutCubic`; Icon scales `1.0 → 1.08` (`200ms easeOutBack` Flutter / `200ms scale-105` Web) |

---

## 4. Cards and Containers

### 4.1 Base Card Specification

| Property | Standard Card (`Card`) | Interactive Press Card (`PressScaleCard`) |
| :--- | :--- | :--- |
| **Background** | `#FFFFFF` (Light) / `#132232` (Dark) | `#FFFFFF` (Light) / `#132232` (Dark) |
| **Border Radius** | `18dp` (`AppTheme.cardRadius = 18.0`) | `18dp` |
| **Border** | `1px solid #E2E8F0` (Light) / `#24394E` (Dark) | Normal: `1px` `#E2E8F0`/`#24394E`; Pressed/Hover: `#2878A5 @ 45–50%` (Light) / `#3A92C2 @ 60%` (Dark) |
| **Shadow (Light)** | `0px 4px 12px rgba(23, 59, 87, 0.05–0.07)` (Note: `TripStatus`, `StudentStatus`, `Preferences`, `More Options`, `NotificationSettings`, and `AppStateCard` omit drop shadow and rely on `1px` border) | Normal: `blur 16, y 6, #173B57 @ 7%`; Pressed: `blur 6, y 2` |
| **Shadow (Dark)** | `none` in Web (`dark:shadow-none`); `0x40000000` in Flutter where shadow is present | Flutter: `0x40000000`; Web: `dark:shadow-none` |
| **Internal Padding** | `16dp` (`14dp` on Notification cards; `H: 24, V: 28` on `AppStateCard`) | `16dp` (`ChildBusCard`) or `H: 14, V: 12` (`_SelectedStopContainer`) |
| **External Margin / Spacing** | Screen margin `16dp` horizontal; `14dp` vertical gap between cards (`12dp` on Notifications; `22dp` between Settings sections) | `14dp` between `ChildBusCard` items |

### 4.2 Card Anatomy by Feature

1. **Home Page Bus Card (`ChildBusCard`)**:
   - **Header Row (`crossAxisAlignment: start`)**:
     - Left: Circular avatar (`46×46` Flutter `radius: 23` / `44×44` Web `w-11 h-11`) in `#EAF0F5`/`#1A334A` with `15px w700` initials (`#173B57`/`#E2ECF5`), `12px` right gap.
     - Middle (`Expanded`): Student name (`16px w700`, `maxLines: 1`, ellipsis) + `3px` gap + `BUS-04 · CG07 AB 1234` (`13px w500 tabular`).
     - Right: Compact `StudentStatusBadge` (`Picked` / `Dropped` / `Absent`).
   - **Divider**: `14px` top/bottom margin (`my-3.5`), `1px` `#EDF2F7`/`#1E3246`.
   - **Footer Row**:
     - Left (`Expanded Wrap`, `spacing: 8, runSpacing: 6`): Blue `Pickup`/`Drop` pill (`Sun`/`Moon` icon `13–14px` + label) + compact `BusStatusBadge` (`Bus Running` / `Approaching` / `Bus Not Running`).
     - Right (`shrink-0`): Right-aligned `ETA` caption (`11–12px`) stacked above value (`16px w700 tabular`, `#D97706`/`#FBBF24` if approaching else `#173B57`/`#E2ECF5`|`#F1F5F9`) + `chevron_right` (`20px`, `#718096`/`#94A3B8`).
   - *Design Rule:* Stop location is intentionally omitted from Home cards.

2. **Bus Tracking Information Cards (`BusDetailsScreen`)**:
   - **Selected Stop Container (`_SelectedStopContainer`)**: `PressScaleCard` (`H: 14, V: 12`), left `44×44` (`radius 12`) pin badge (`#E8F3FA`/`#16324A` or warning tint if unset), middle title (`Selected Stop: City Garden`, `15px w700`) + subtitle (`landmark`, `12px`), right `40×40` (`radius 10`) edit-location icon box (`#EAF0F5`/`#1A334A`).
   - **ETA Card (`_EtaSectionCard`)**: `16px` padding, left `48×48` (`radius 14`) clock box, middle `Estimated Arrival` (`13px w600`) + `22px w700 tabular` ETA + `Simulated demo ETA · Not live GPS` (`12px`), right `48×48` (`radius 14`) Refresh button.
   - **Trip Status Card (`_TripStatusCard`)**: `16px` padding; Header (`Trip Status` `16px w700` + `BusStatusBadge`); Divider (`12px` spacing); 2-column grid (`Bus Number` | `Vehicle`); Divider; Stacked `_StaffContactRow` items for `Driver` and `Conductor` (role caption `12px`, name `14px w600` + inline `34×34`/`32×32` Call button right beside name). *Note: Trip type (`Pickup Trip`) is intentionally omitted.*
   - **Student Status Card (`_StudentStatusCard`)**: `16px` padding, `Row`: left `Student Status` (`16px w700`) + descriptive timestamp text (`Boarded bus safely at 06:45 AM`, `13px`), right full-size `StudentStatusBadge`.

3. **Attendance Records Table Card (`_AttendanceTableCard`)**:
   - Container: `radius 18`, `1px` border, `clipBehavior: antiAlias`.
   - **Table Header**: Full-width `#F0F4F8`/`#1A2D42` strip, `H: 16, V: 12`, `10`-column ratio (`flex: 3` **Date** | `flex: 7` **Status & Time**), `12px w700` `#173B57`/`#E2ECF5`. *(No Trip column.)*
   - **Table Rows (`_AttendanceGroupRow`)**: `H: 16, V: 14`, separated by `1px` divider.
     - Left (`flex 3`): `Date` (`30 Apr`, `14px` Flutter / `13.5px` Web `tabular-nums`, `w600` Flutter / `w700` Web).
     - Right (`flex 7`): `Wrap` (`spacing: 16`, `runSpacing: 10`) containing side-by-side vertical columns for Pickup and Drop events:
       - Top: Rounded badge (`H: 10, V: 6`, `radius: 10`, `16px` icon + `12px w600` label — `Picked` / `Dropped` / `Absent` / `Drop` pending).
       - Bottom (`5px` top gap Flutter / `4px` Web): Centered timestamp (`06:45 AM`, `02:12 PM`, or `--` in muted color; `11.5px w500 tabular`).

4. **Notification Cards (`_NotificationItemCard`)**:
   - `radius 18`, `14px` padding, `Row(crossAxisAlignment: start)` with `44×44` (`radius 12`) category-tinted icon box, `12px` gap, title (`15px`/`14.5px w700`) + optional `9×9`/`10×10` unread blue dot, `4px` gap, description (`13px`), `6px` gap, `timeAgo` (`12px`).
   - Unread uses tinted `#E8F3FA` / `#16324A` background and blue-tinted border; Read reverts to standard `#FFFFFF` / `#132232` card.

5. **Settings Sections (`SettingsScreen` & `NotificationSettingsScreen`)**:
   - **Profile Card**: `16px` padding, `56×56` (`radius 28`) avatar + name (`16px w700`) + email (`12px`) + phone (`12.5px`/`12px tabular`). *(No Edit button.)*
   - **Grouped List Cards** (`Preferences`, `More Options`, `NotificationSettings`): Single `radius 18` container with `1px` outer border and `1px` `#EDF2F7`/`#1E3246` internal horizontal dividers (`clipBehavior: antiAlias`).

---

## 5. Navigation and Scrolling

### 5.1 Bottom Navigation Bar
- **Visibility:** Persistent on the 3 primary shell tabs (`Home`, `Attendance`, `Settings`). Hidden on pushed subpages (`Bus Details`, `Full-Screen Map`, `Stop Selection`, `Notifications`, `Notification Settings`).
- **Dimensions:** `height: 66dp` (plus bottom `SafeArea` inset in Flutter). Equal 3-column distribution (`Expanded` / `grid-cols-3`).
- **Surface:** `#FFFFFF` / `#132232`, `1px` top border (`#E2E8F0` / `#24394E`), top shadow `blur 14, offset (0, -3), #173B57 @ 6–7%` (Light only).
- **Icons & Labels:**
  - `Home`: `home_outlined` / `home_rounded` (`Home` Lucide)
  - `Attendance`: `fact_check_outlined` / `fact_check_rounded` (`ClipboardCheck` Lucide)
  - `Settings`: `settings_outlined` / `settings_rounded` (`Settings` Lucide)
  - Icon size: `23dp` (Flutter) / `22px` (Web). Label: `11.5px` (`w700` active, `w500` inactive), `3px` gap in Flutter / `2px` in Web.
- **Tab State Preservation:**
  - Flutter uses `Stack` + `_TabFadeWrapper` (`IgnorePointer` + `AnimatedOpacity` `240ms easeOutCubic`) so all 3 tab widget trees and scroll offsets stay alive.
  - Web renders the active tab conditionally with `.animate-tab-enter` (`240ms`), while `App.tsx` hoists all child/month/theme/preference state above the tabs so selections never reset.

### 5.2 Screen Transition Animations
- **Flutter (`AppRoutes.buildSmoothRoute`)**: `PageRouteBuilder` combining `FadeTransition` + `SlideTransition` (`Offset(0, 0.03) → Offset.zero`) + `ScaleTransition` (`0.988 → 1.0`). Forward duration: **`360ms`** (`Curves.easeOutQuart`); Reverse duration: **`280ms`** (`Curves.easeInOutCubic`).
- **Web (`src/index.css`)**: `.animate-page-enter` (`340ms cubic-bezier(0.22, 1, 0.36, 1)` from `opacity: 0; translate3d(0, 14px, 0) scale(0.99)`).

### 5.3 Scrolling Behavior Across Every Screen
- **Scroll Indicators / Scrollbars:** Globally hidden on both platforms (`_SoothingScrollBehavior.buildScrollbar` returns `child` directly in Flutter; `scrollbar-width: none` + `*::-webkit-scrollbar { display: none }` in Web).
- **Vertical Physics:**
  - **Flutter:** `BouncingScrollPhysics(decelerationRate: ScrollDecelerationRate.normal, parent: AlwaysScrollableScrollPhysics())` applied app-wide via `MaterialApp.scrollBehavior`.
  - **Web (`SoothingScrollArea`):** Custom `requestAnimationFrame` exponential damping (`lerpAlpha = 1 - Math.exp(-8.5 * dt)`), mouse drag-to-scroll with momentum (`dragVelocity * 11`), and rubber-band overscroll cushion capped at `±32px` (`0.22` damping factor, `-10 * dt` spring-back).
- **Per-Screen Scroll & Sticky Rules:**
  - `Home`: Sticky rounded navy header (`shrink-0`); body scrolls vertically with `RefreshIndicator` (Flutter) pull-to-refresh.
  - `Attendance`: Sticky rounded navy header; `ChildSelector`, compact month bar, and whole-month table all scroll together inside the vertical scroll area.
  - `Settings`: Sticky rounded navy header; Profile card, `Preferences`, and `More Options` scroll vertically.
  - `Bus Details`: Sticky rectangular `AppBar` (`shrink-0`); `Selected Stop`, `Map`, `ETA`, `Trip Status`, and `Student Status` scroll vertically.
  - `Full-Screen Map`: Non-scrolling; sticky `AppBar` + `Expanded` map filling remaining viewport height.
  - `Stop Selection`: Non-scrolling outer column; sticky `AppBar` + `Expanded` map + sticky bottom panel (`shrink-0`) containing a **horizontal** scrollable stop chip row (`height: 48` Flutter `ListView.separated`, `overflow-x-auto` Web).
  - `Notifications`: Sticky `AppBar`; vertical scrollable list of alert cards.
  - `Notification Settings`: Sticky `AppBar`; `ChildSelector` + toggles card scroll vertically.
- **Scroll-to-Top on Tab Re-Tap:** `Unspecified` (not implemented in Phase 1).
- **Safe Area & Bottom Padding:** Custom rounded headers use `SafeArea(bottom: false)`; pushed screens wrap body in `SafeArea(top: false)`; bottom navigation uses `SafeArea(top: false)`. Scrollable bodies apply `24dp`–`28dp` bottom padding (`pb-6` / `pb-7`).
- **Keyboard Opening Behavior:** `Unspecified` in active UI (Parent App Phase 1 has no active text input fields; Flutter `Scaffold` default `resizeToAvoidBottomInset: true` applies). *Guidance for Bus/School apps:* Wrap scrollable forms in `SafeArea` + `ListView` / `SingleChildScrollView` so focused search or login inputs remain clear of the software keyboard.

---

## 6. Screen Layouts

### 6.1 Complete User Journey Flow
```text
[MainShellScreen: 3 Persistent Tabs]
  ├── Tab 0: Home ──(Tap Profile Avatar)──────────────────► Tab 2: Settings
  │     ├──(Tap Notification Bell)────────────────────────► Notifications (marks seen items read on pop)
  │     └──(Tap ChildBusCard)─────────────────────────────► Bus Details
  │           ├──(Tap Map / Expand Icon)──────────────────► Full-Screen Map
  │           ├──(Tap Selected Stop Card)─────────────────► Stop Selection ──(Save Stop)──► pops w/ Toast/SnackBar
  │           └──(Tap Driver/Conductor Call Icon)─────────► Call Confirmation Dialog ──► Toast/SnackBar
  ├── Tab 1: Attendance (Independent Child + Month filters)
  └── Tab 2: Settings
        ├──(Toggle Dark Mode Switch)──────────────────────► App-wide Light/Dark theme switch
        ├──(Tap Notifications Row)────────────────────────► Notification Settings (Independent Child + 5 toggles + 5/10/15/20/30 min chips)
        └── More Options Section
              ├── Help & Support / About / Privacy / Terms► Info Dialog
              └── Logout ─────────────────────────────────► Confirm Logout Dialog
```

### 6.2 Screen-by-Screen Specifications

| Screen | Background | Header Design | Component Order (Top → Bottom) | Padding & Gaps | Scroll & Sticky | Empty / Loading / Error States |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Home** | `#F4F7FA` / `#0B1520` | Navy `#173B57`/`#132E47`, `radius-b: 24`, padding `18,14,14,20` (Flutter) / `px-4 pt-4 pb-5` (Web). Row: `48×48` Initials Avatar + Greeting (`13px`) / Parent Name (`20–21px`) + `48×48` Bell w/ amber badge | 1. Navy Header (sticky)<br>2. Section Row (`My Children (N)` \| `Tap card for live map`)<br>3. `ChildBusCard` list | Body padding `16,18,16,24` (Flutter) / `px-4 pt-4 pb-6` (Web); `12px` after section row; `14px` between cards | Sticky header; vertical bounce/soothing scroll; pull-to-refresh (Flutter) | Loading: `AppLoadingView` (`Loading your children's buses...`)<br>Error: `apiFailure` (`Try Again`)<br>Empty: `noChildren` (`Refresh`) |
| **2. Bus Tracking (`BusDetails`)** | `#F4F7FA` / `#0B1520` | Rectangular Navy `AppBar` (`titleSpacing: 0`), `48×48` Back arrow + Student Name (`16.5px w700`) + Bus Number (`12px`) | 1. AppBar (sticky)<br>2. `_SelectedStopContainer`<br>3. `DemoTrackingMap` (`h: 268`)<br>4. `_EtaSectionCard`<br>5. `_TripStatusCard` (Driver + Conductor + Call buttons)<br>6. `_StudentStatusCard` | Body padding `16,16,16,28`; gaps `16px` after Stop & Map, `14px` between bottom cards (`space-y-4` in Web) | Sticky AppBar; vertical scroll; Call dialog modal centered (`max-w-[340px]`) | Missing child: `noChildren`<br>Map off: `mapUnavailable` (`Reload Map`)<br>Tracking off: `trackingUnavailable`<br>No stop: `No selected stop` state inside Stop card |
| **3. Full-Screen Map** | `#F4F7FA` / `#0B1520` | Rectangular Navy `AppBar`, `48×48` Close (`X`) button + `Name · BusNumber` (`16px`) + `Stop: Name` (`12px`) | 1. AppBar (sticky)<br>2. `Expanded` `DemoTrackingMap` (`height: null` / `h-full`) | Map outer padding `12px` all sides (`p-3`) | Non-scrolling; pan & zoom inside map | Inherits `isMapAvailable` / `isTrackingAvailable` guard from `BusDetails` |
| **4. Stop Selection** | `#F4F7FA` / `#0B1520` | Rectangular Navy `AppBar`: Back button + `Select Your Stop` (`17–18px`) + subtitle `For Name · Current: Stop` (`12px`, bottom `10px`) | 1. AppBar (sticky)<br>2. `Expanded` `DemoTrackingMap` (interactive pins, no bus)<br>3. Bottom Panel (`radius-t: 24`): `Nearby Stops (N)` → Horizontal chip strip → Selected stop summary box → `Save Stop` button (`h: 50`) | Map padding `12,12,12,8` (`p-3` Web); Drawer padding `16,14,16,16` (Web `px-4 pt-3.5 pb-4`); `12–14px` vertical gaps | Non-scrolling outer layout; horizontal scroll on stop chips; sticky bottom panel | Disabled `Save Stop` button + `Tap a stop marker on the map` prompt until a stop is picked |
| **5. Attendance History** | `#F4F7FA` / `#0B1520` | Navy `radius-b: 24`, padding `18,16,18,20` (Flutter) / `px-4 pt-4 pb-5` (Web): `Attendance History` + `Daily pickup and drop logs by student` | 1. Navy Header (sticky)<br>2. `ChildSelectorDropdown`<br>3. Month row: `N school days` (left) + `_MonthSelectorBox` (right)<br>4. `_AttendanceTableCard` (whole-month records) | Body `16,16,16,24`; `12px` after Student Selector; `16px` (`mt-4`) gap above Attendance Table | Sticky header; vertical scroll over whole-month table | Loading: `AppLoadingView`<br>No children: `noChildren`<br>No rows: `noAttendance` |
| **6. Settings** | `#F4F7FA` / `#0B1520` | Navy `radius-b: 24`: `Settings` + `Account details & app preferences` | 1. Navy Header (sticky)<br>2. `_ParentProfileCard` (read-only)<br>3. `Preferences` heading + card (`Dark Mode` switch row + `Notifications` navigation row)<br>4. `More Options` heading + card | Body `16,18,16,28`; `22px` (Flutter) / `20px` (Web) section gap; `10px` below section heading | Sticky header; vertical scroll; Info/Logout modals centered (`max-w-[340px]`) | Loading: `AppLoadingView` (`Loading settings...`) |
| **7. Notification Settings** | `#F4F7FA` / `#0B1520` | Rectangular Navy `AppBar`: `48×48` Back + `Notification Settings` (`17–18px`) | 1. AppBar (sticky)<br>2. `ChildSelectorDropdown`<br>3. Single grouped card: `Bus Started`, `Bus Near Stop` (+ expandable `5/10/15/20/30 min` tray), `Student Picked`, `Student Dropped`, `Student Absent` | Body `16,18,16,28`; `14px` gap below ChildSelector; `56px` min row height | Sticky AppBar; vertical scroll; `220ms` cross-fade interval tray | Loading: `AppLoadingView`<br>No children: `noChildren` |
| **8. Notifications Feed** | `#F4F7FA` / `#0B1520` | Rectangular Navy `AppBar`: `48×48` Back + `Notifications` + conditional `Mark all read` `TextButton` (`unreadCount > 0`) | 1. AppBar (sticky)<br>2. Vertical list of `_NotificationItemCard` | Body `16,16,16,24`; `12px` gap between cards (`space-y-3`) | Sticky AppBar; vertical scroll; navigating back auto-marks seen unread items as read unless manually toggled unread | Empty: `noNotifications` centered card |
| **9. More Options** | *Embedded in Settings* | Section heading `More Options` (`18px` Flutter / `17px` Web `w700`) above grouped menu card | 1. `Help & Support`<br>2. `About Application`<br>3. `Privacy Policy`<br>4. `Terms and Conditions`<br>5. `Logout` (destructive `#DC2626`/`#F87171`) *(Manage Children removed)* | Row `minHeight: 54`, `H: 16, V: 12`; `22px` icon (`20px` Web) + `14px` gap + `15px`/`14.5px` label + `20px` chevron | Scrolls inside Settings; tapping rows opens centered `AlertDialog` (`radius 20`, `max-w-[340px]`) | N/A |

---

## 7. Map Design

### 7.1 Canvas & Vector Road Geometry (`DemoTrackingMap`)
- **Container:** Rounded `18dp` card (`#FFFFFF`/`#132232`), `1px` border (`#E2E8F0`/`#24394E`), `height: 268dp` on `BusDetailsScreen` (`height: null` / `h-full` on Full-Screen Map and Stop Selection).
- **Canvas Background (`mapLand`):** `#F8FAFC` (Light) / `#0F1C2B` (Dark).
- **City Blocks & Parks:**
  - Block (`mapBlock` `#EAF0F6`/`#16273A`): `(0.06w, 0.12h, 0.22w, 0.18h)`, radius `10` (Flutter) / `3` (SVG).
  - Park 1 (`mapPark` `#E3F2EA`/`#132D2B`): `(0.56w, 0.16h, 0.26w, 0.24h)`, radius `14` / `4`.
  - Park 2 (`mapPark` `#E3F2EA`/`#132D2B`): `(0.40w, 0.62h, 0.24w, 0.22h)`, radius `12` / `4`.
- **Roads Grid:** 3 horizontal avenues (`y = 0.30h, 0.56h, 0.78h`) and 3 vertical streets (`x = 0.30w, 0.50w, 0.74w`), `StrokeCap.round`.
  - Outer road border (`mapRoadOutline` `#D9E2EC`/`#22364C`): `14px` (Flutter) / `4.2` SVG units (Web).
  - Inner road fill (`mapRoad` `#FFFFFF`/`#2D455E`): `11px` (Flutter) / `3.1` SVG units (Web).
- **Route Line:** Connects `(0.14w, 0.80h) → (0.32w, 0.56h) → (0.50w, 0.48h) → (selectedStop.mapX, selectedStop.mapY)` (curved quadratics in Flutter, polyline segments in Web). Shown only when `interactiveStopSelection == false`.
  - Soft glow: `#2878A5 @ 20–22%` / `#4FAEE3 @ 25%`, width `9px` (Flutter) / `3.2` SVG units (Web).
  - Dashed path: `#2878A5` / `#4FAEE3`, width `3.5px` (Flutter) / `1.3` SVG units (Web), dash pattern `10px` dash / `6px` gap (`2.5 2` SVG).

### 7.2 Markers, Controls, Zoom/Pan & Animation
- **Bus Marker:** Visible when `interactiveStopSelection == false`.
  - Circle: `38×38` (Flutter) / `36×36` (Web), `2.5px` `#FFFFFF`/`#132232` border, shadow `blur 8, y 3, #173B57 @ 20%`. Fill: `#2878A5`/`#3A92C2` when `Bus Running`, `#718096`/`#64748B` when `Bus Not Running`. Icon: Bus `20px` (Flutter) / `16px` (Web) in `#FFFFFF`.
  - Label Pill (`2px` below circle): `#173B57` (Flutter & Light Web) / `#1E4466` (Dark Web), radius `6`, padding `H: 6, V: 1.5`, text `9.5px w700 #FFFFFF` (`BUS-04`).
- **Stop Markers:**
  - **Unselected Minor Stop (Tracking View):** `8×8` dot (`#718096 @ 45%` / `#94A3B8 @ 45%`) with `1.5px` `#FFFFFF`/`#132232` border.
  - **Interactive / Selected Stop Pin (inside `48×48` tap target):**
    - Selected: `36×36` circle, `#2878A5`/`#3A92C2` fill, `2.5px` (Flutter) / `2px` (Web) `#FFFFFF`/`#132232` border, pin icon `20px`/`16px` `#FFFFFF`, scale `1.15` (Flutter) / `1.10` (Web). Label pill: `#173B57`/`#1E4466` fill, `#FFFFFF` `10px w700`.
    - Unselected (Stop Selection screen): `30×30` (Flutter) / `28×28` (Web) circle, `#FFFFFF`/`#132232` fill, `#2878A5`/`#3A92C2` border & pin icon, scale `0.94` (Flutter). Label pill: `#FFFFFF @ 92–95%` / `#132232 @ 95%`, `#E2E8F0`/`#24394E` border, `#263746`/`#F1F5F9` `10px w700`.
- **Zoom & Pan:**
  - **Flutter:** `InteractiveViewer` (`minScale: 1.0`, `maxScale: 2.2`, `panEnabled: true`, `scaleEnabled: true`), button zoom steps `±0.3`, recenter resets to `Matrix4.identity()`.
  - **Web:** CSS `transform: scale(${zoom})` (`1.0` to `2.1`, button step `±0.25`, `200ms ease-out`); drag-panning `Unspecified` in Web preview.
- **Bus Motion Rules:**
  - `Bus Running`: Continuous loop along route (`10s` linear repeat in Flutter; `+0.09/s` rAF tick in Web).
  - `Bus Not Running`: Animation stops; bus remains stationary at progress `0.14`.
- **Map Overlays & States:**
  - Top-Left: `Demo Tracking` badge (`top: 12, left: 12`, `H: 10, V: 6`, radius `10`, `Route` or `PauseCircle` icon + `12px w600` text).
  - Top-Right: Fullscreen expand button (`top: 12, right: 12`) when `onMapTap` is provided.
  - Bottom-Right: Vertical stack (`6px` gap) of `+` (Zoom In), `-` (Zoom Out), and `My Location` (Recenter) buttons (`48×48`).
  - ETA & Tracking Status: Displayed below the map in `_EtaSectionCard` (`Estimated Arrival`, `Simulated demo ETA · Not live GPS`, Refresh button) and `_TripStatusCard`.

---

## 8. Status and Notification Design

### 8.1 Status Badges (`StatusBadge` / `StudentStatusBadge` / `BusStatusBadge`)
All badges use `radius: 10`, `1px` colored border, leading icon + explicit text label (`12px w600` regular, `11.5px w600` compact; padding `H: 10, V: 6` regular, `H: 8, V: 4` compact; icon `15px` regular, `13px` compact in Flutter / `16px` & `14px` in Web).

| Status Label | Icon | Light (FG / BG / Border) | Dark (FG / BG / Border) | Condition |
| :--- | :--- | :--- | :--- | :--- |
| **Bus Running** | Bus (`directions_bus_rounded`) | `#16A34A` / `#ECFDF5` / `#BBF7D0` | `#4ADE80` / `#123225` / `#1F533C` | `busStatus == running` & `etaMinutes > 5` or `null` |
| **Approaching** | Navigation (`near_me_rounded`) | `#D97706` / `#FFFBEB` / `#FDE68A` | `#FBBF24` / `#332611` / `#5C421A` | `busStatus == running` & `etaMinutes <= 5` |
| **Bus Not Running** | Pause Circle (`pause_circle_outline_rounded`) | `#718096` / `#F0F4F8` / `#E2E8F0` | `#94A3B8` / `#1A2D42` / `#24394E` | `busStatus == notRunning` |
| **Picked** | Check Circle (`check_circle_rounded`) | `#16A34A` / `#ECFDF5` / `#BBF7D0` | `#4ADE80` / `#123225` / `#1F533C` | `studentStatus == picked` |
| **Dropped** | Home (`home_rounded`) | `#2878A5` / `#EFF6FF` / `#BFDBFE` | `#60B4E8` / `#142D44` / `#234D73` | `studentStatus == dropped` |
| **Absent** | Cancel (`cancel_rounded`) | `#DC2626` / `#FEF2F2` / `#FECACA` | `#F87171` / `#381A1D` / `#63292F` | `studentStatus == absent` |

### 8.2 Notification States & Settings
- **Notification Enabled / Unread:**
  - Feed Card: Blue-tinted translucent fill (`#E8F3FA @ 45–55%` / `#16324A @ 65%`), blue border (`#2878A5 @ 35–45%` / `#3A92C2 @ 50%`), trailing unread indicator dot (`9×9` Flutter / `10×10` Web in `#2878A5`/`#5EB0DE`).
  - Home Bell Icon: Amber count badge (`#D97706`, `1.5px` `#173B57`/`#132E47` border, `10px w700` count) pulsing smoothly (`1200ms`).
  - Preference Toggle ON: Track `#173B57`/`#3A92C2`, thumb shifted `+20px` right; when `Bus Near Stop` is ON, the `Alert me when bus is within:` tray expands smoothly.
- **Notification Disabled / Read:**
  - Feed Card: Standard `#FFFFFF`/`#132232` card surface, `#E2E8F0`/`#24394E` border, no unread dot.
  - Home Bell Icon: No badge, pulse stopped.
  - Preference Toggle OFF: Track `#E2E8F0`/`#24394E`, thumb at `0px`; `Bus Near Stop` interval drawer collapses cleanly.
- **Read-on-Exit Behavior:** Opening `NotificationsScreen` displays unread items highlighted. Navigating back automatically marks seen unread notifications as read, **except** items the user explicitly tapped to keep/mark unread (`_manuallyKeptUnreadIds` / `manuallyKeptUnreadRef`).
- **Notification Settings Rules & Intervals:**
  - Configured independently per child via `ChildSelector`.
  - Five toggles: `Bus Started`, `Bus Near Stop`, `Student Picked`, `Student Dropped`, `Student Absent`.
  - **Configurable `Bus Near Stop` Alert Intervals:** Exactly **`5`, `10`, `15`, `20`, and `30` minutes** (`kNearStopIntervalOptions` / `NEAR_STOP_INTERVAL_OPTIONS`), displayed as `ChoiceChip` pills inside a `#F0F4F8`/`#1A2D42` sub-drawer (`H: 16, T: 10, B: 14`).

---

## 9. Animations and Interactions

| Interaction / Element | Flutter Implementation | Web Implementation | Duration & Curve | Behavior Details |
| :--- | :--- | :--- | :--- | :--- |
| **Button Press** | Material `InkRipple` (`splashColor 8%/14%`, `highlightColor 4%/8%`) | CSS `button, [role="button"]` transition + `active:scale-95` / `active:scale-[0.985]` | Web: `220ms cubic-bezier(0.22, 1, 0.36, 1)`; Flutter: Material ripple default | Tactile scale-down & smooth color/border hover transition |
| **Card Press (`PressScaleCard`)** | `AnimatedScale` (`1.0 → 0.978`) + `AnimatedContainer` border/shadow morph | `active:scale-[0.985]` + border tint hover | Scale `180ms easeOutCubic`; Container `220ms easeOutCubic` | Card depresses slightly and reduces shadow blur (`16 → 6`) while pressed |
| **Page Transition** | `PageRouteBuilder`: Fade + Slide `(0, 0.03)→0` + Scale `0.988→1.0` | `.animate-page-enter`: Fade + `translateY(14px)→0` + `scale(0.99)→1` | Flutter: `360ms easeOutQuart` (forward), `280ms easeInOutCubic` (reverse); Web: `340ms cubic-bezier(0.22, 1, 0.36, 1)` | Vertical micro-lift with subtle scale and fade |
| **Bottom Nav Transition** | `_TabFadeWrapper` `AnimatedOpacity` + Pill `AnimatedContainer` + Icon `AnimatedScale` (`1.0→1.08`) | `.animate-tab-enter` (`translateY(6px)→0` + fade) + pill `scale-105` | Tab fade `240ms`; Pill `220ms easeOutCubic`; Icon `200ms easeOutBack` | Smooth cross-fade content + springy icon pop |
| **Dropdown Opening** | Native `DropdownButton` menu (`borderRadius: 14` or `12`) | Native `<select>` overlay (`opacity-0`) | Native OS/Material menu animation | No custom dropdown menu animation defined beyond platform default |
| **Toggle Animation** | `_AnimatedPillSwitch`: `AnimatedContainer` + `AnimatedAlign` + `AnimatedCrossFade` (`Bus Near Stop` tray) | `AnimatedSwitch`: CSS `transition-colors` + `translate-x-[20px]` | `200ms easeOutCubic` (switch); `220ms` (`AnimatedCrossFade`) | Thumb glides smoothly across `50×30` track |
| **Loading Animation** | `AppLoadingView`: `FadeTransition` (`0.45 ↔ 1.0`) + `CircularProgressIndicator` (`3px` stroke) | Tailwind `animate-pulse` container + `animate-spin` ring (`3px` border) | Flutter opacity pulse `1100ms easeInOut` repeating reverse | Breathing skeleton cards with spinner |
| **Refresh ETA Animation** | `RotationTransition` on refresh icon + `AnimatedSwitcher` for ETA text | `animate-spin` on `RefreshCw` + spinner replacement (`650ms` simulated delay) | Icon spin `700ms` linear loop; Text `AnimatedSwitcher 220ms` | Spins during fetch, snaps cleanly back to `0` on completion |
| **Bus Marker Movement** | `AnimationController` (`_busController`) driving `CustomPaint` + marker position | `requestAnimationFrame` delta loop (`+0.09/s`) | `10s` linear repeat (Flutter) / `~11.1s` cycle (Web) | Smooth path interpolation when running; immediately halts at `0.14` when stopped |
| **Stop Marker Animation** | `AnimatedScale` (`0.94 → 1.15`) on selection change | CSS `transition-transform duration-200` (`scale-110` selected, `group-hover:scale-105`) | Flutter: `220ms easeOutBack`; Web: `200ms` | Selected stop pin pops outward with subtle overshoot |
| **Dialog Appearance** | `showGeneralDialog`: Fade + `ScaleTransition` (`0.94 → 1.0`) over `#000000 @ 45–48%` | `.animate-page-enter` inside `#000000 @ 50%` backdrop | `220ms easeOutCubic` / `easeInCubic` (Flutter) | Crisp center zoom-in without harsh pop |
| **Bottom Sheet Appearance** | `Unspecified` (`showModalBottomSheet` not used; `StopSelection` uses static docked `radius-t: 24` panel) | `Unspecified` | `Unspecified` | *Recommended Extension:* If modals/sheets are added in Bus/Fleet/School apps, use `260ms easeOutCubic` slide-up with `radius-t: 24` |
| **Theme Switch (Light ↔ Dark)** | `MaterialApp.themeAnimationDuration` | CSS `transition: background-color 240ms ease, color 240ms ease` | `260ms easeOutCubic` (Flutter) / `240ms` (Web) | Smooth global color transition |

---

## 10. Spacing and Dimensions

| Token / Element | Exact Value (`dp` / `px`) | Notes |
| :--- | :--- | :--- |
| **Screen Outer Margin (Desktop Web)** | `24px` (`lg:py-6 lg:px-6`) | Mobile preview sits in `412×780` frame (`32px` grid gap to Inspector) |
| **Scroll Body Horizontal Padding** | `16` | Consistent `px-4` (`16dp`) across all screens (`20` on Home error/empty fallback in Flutter) |
| **Scroll Body Top Padding** | `16` (`Attendance`, `Notifications`) / `18` (`Home`, `Settings`, `NotificationSettings`) | `16` on `BusDetails` |
| **Scroll Body Bottom Padding** | `24` (`Home`, `Attendance`, `Notifications`) / `28` (`BusDetails`, `Settings`, `NotificationSettings`) | Ensures clear scroll clearance above bottom nav / safe area |
| **Map Frame Padding (`FullScreenMap`, `StopSelection`)** | `12` (`12, 12, 12, 8` on Flutter `StopSelection`) | Framing around full-height map cards |
| **Card Internal Padding** | `16` (Standard), `14` (`Notifications`), `H: 14, V: 12` (`Selected Stop`), `H: 24, V: 28` (`AppStateCard`) | `12px–14px` in dialogs/modals (`p-5` = `20px`) |
| **Card-to-Card Vertical Spacing** | `14` (`Home` cards, `BusDetails` bottom cards, `NotificationSettings` after selector), `12` (`Notifications` cards, `Attendance` after selector), `16` (after Stop/Map cards & above Attendance Table) | `space-y-3.5` (`14px`) / `space-y-4` (`16px`) / `space-y-3` (`12px`) |
| **Section Vertical Spacing (`Settings`)** | `22` (Flutter) / `20` (Web `space-y-5`) | Between Profile → Preferences → More Options |
| **Header Heights** | Rounded Header: Auto-height (`~78–86dp` + top safe area); `AppBar`: standard `56dp` (`StopSelection` adds `30dp` bottom subtitle strip) | Header bottom padding `20dp` (`pb-5`) |
| **Bottom Navigation Height** | `66` (+ bottom `SafeArea`) | `66px` fixed (`h-[66px]`) |
| **Button Heights** | Standard: `48` min; Primary CTA (`Save Stop`): `50`; Web Modal/Header TextBtn: `44`; Compact Call Icon: `34` (Flutter) / `32` (Web); Web Interval Chip: `36` | Minimum standard touch target is `48×48` (`AppTheme.minTouchTarget`) |
| **Icon Sizes** | Empty State Circle Icon: `28` (`56×56` circle); ETA Clock / Bell / Map Controls: `24` (Flutter) / `20–24` (Web); Back / Chevron / Settings Row: `20–22`; Bottom Nav: `23` (Flutter) / `22` (Web); Toggle / Stop / Call Icon: `16–20`; Status Badge: `13–16` | Paired with `34–48dp` containers |
| **Border Radii** | Cards & Notification Items: `18`; Rounded Headers & Bottom Drawer: `24`; Dialogs: `20`; Buttons / Dropdowns / ETA Box / Nav Pill: `14`; Inputs / Map Buttons / Month Box / Icon Tiles: `12`; Interval Chips & Call Buttons: `10`; Micro Map Labels: `6`; Avatars & Switches: `Circle / 9999px` | Strict hierarchy (`24 > 20 > 18 > 14 > 12 > 10 > 6`) |

---

## 11. Reusable Component Library

| Component Name (Flutter / Web) | Purpose | Key Visuals & Dimensions | Colours & Typography | Interaction & Cross-App Reuse |
| :--- | :--- | :--- | :--- | :--- |
| **`PressScaleCard`** *(Flutter; inline button in Web)* | Tactile clickable card wrapper | `radius: 18`, `1px` border, `blur 16→6` shadow | Card bg, `secondary @ 45%` highlight border | `0.978` press scale (`180ms`). **Reuse in:** Parent, Bus (trip cards), Fleet (bus cards), School Web (summary cards) |
| **`StatusBadge` / `StudentStatusBadge` & `BusStatusBadge`** | Color + icon + text semantic pill | `radius: 10`, `H: 8–10, V: 4–6`, `1px` border | Semantic fg/bg/border; `11.5–12px w600` | Read-only status indicator. **Reuse in:** All 4 apps (`Picked`/`Dropped`/`Absent`, `Running`/`Approaching`/`Not Running`) |
| **`ChildSelectorDropdown` / `ChildSelector`** | Rich student switcher dropdown | `radius: 14`, `34–36px` avatar, `itemHeight: 56` | Card bg, `primarySoft` avatar, `14.5px w700` + `12px` | Preserves independent per-screen selection. **Reuse in:** Parent App; adaptable as **Route/Bus Selector** in Fleet Manager & School Dashboard |
| **`AnimatedPreferenceSwitchRow` / `AnimatedSwitch`** | Settings toggle row with pill switch | Row `minHeight: 56`; Icon `38×38` (`radius 10`); Switch `50×30` | `primary`/`secondary` active track, `border` inactive | `200ms` slide + full-row tap. **Reuse in:** Parent, Bus (offline/sync settings), Fleet, School Web |
| **`DemoTrackingMap`** | Interactive vector map with animated bus & stop pins | `radius: 18`, `height: 268` or `Expanded`, `48×48` map controls | Map palette tokens; `10px` stop labels, `9.5px` bus pill | Zoom (`1–2.2`), pan, tap stop/map. **Reuse in:** Parent, Fleet Manager (multi-bus tracking), School Dashboard (live fleet map) |
| **`AppStateCard`** | Standardized empty, warning, and error cards | `radius: 18`, `H: 24, V: 28`, `56×56` tinted icon circle | Info/Warning/Error soft icon tint + optional primary CTA | 7 named factory variants. **Reuse in:** All 4 apps (add offline/no-trips/no-fleet variants using same structure) |
| **`AppLoadingView` / `LoadingStateView`** | Animated loading state with skeleton cards | `36×36` spinner + two `96dp` (`h-24`) placeholder cards (`radius: 18`) | `secondary` spinner; card bg + border; `13px` muted text | Pulsing opacity (`1100ms`). **Reuse in:** All 4 apps |
| **`SoothingScrollArea`** *(Web)* / **`_SoothingScrollBehavior`** *(Flutter)* | Hidden-scrollbar inertial scroll container | `flex-1`, `overscroll-contain` / `BouncingScrollPhysics` | Transparent | Essential across all mobile & web-framed scrollable panels |
| **`_ParentBottomNavBar`** / Shell Nav | 3-destination persistent mobile bottom bar | `height: 66` + `SafeArea`, pill `radius: 14` | Card bg, `primarySoft`/`secondarySoft` active pill | **Reuse in:** Parent App, Bus App, Fleet Manager App (adapted tab destinations) |
| **`_MonthSelectorBox`** | Compact dropdown pill for month filtering | `minHeight: 44–48`, `radius: 12`, `H: 12` | Card bg, `secondary` calendar icon, `13px w600` | Preserves selected month. **Reuse in:** Attendance & Trip Report views in Fleet & School Dashboard |
| **`_AttendanceTableCard`** | Grouped daily log table (`Date` \| `Status & Time`) | `radius: 18`, `3:7` column split, `#F0F4F8`/`#1A2D42` header | Card bg, semantic event badges + `11.5px` time below | **Reuse in:** Parent App & School Dashboard student detail drawer |
| **`_StaffContactRow` & Call Dialog** | Inline name + compact call button + demo modal | `34×34`/`32×32` (`radius: 10`) button; modal `max-w-[340px]` | `secondarySoft` button, `14px` name, `15px` phone | **Reuse in:** Parent, Fleet Manager (call driver/conductor), School Dashboard |

---

## 12. Responsive Design

### 12.1 Mobile Flutter Rules (Small Phones, Large Phones & Density Scaling)
- **Tested Minimum Viewport:** `320 × 568` logical pixels at `1.0` DPR (`test/parent_app_test.dart` explicitly tests overflow-free rendering on `320×568`).
- **Overflow Prevention Patterns Used:**
  - Every `Row` with variable text wraps titles in `Expanded` or `Flexible` with `maxLines: 1, overflow: TextOverflow.ellipsis`.
  - Footer tag rows (`ChildBusCard`) and attendance event pairs (`_AttendanceGroupRow`) use **`Wrap`** instead of rigid `Row`s so badges wrap gracefully on narrow `320dp` screens without `RenderFlex` overflow.
  - Driver and Conductor contact rows are stacked vertically (below the 2-column `Bus Number | Vehicle` row) so long names + the call button never collide horizontally.
  - `demo_tracking_map.dart` clamps pin positions within `(4.0 .. canvasSize - 52)` so edge pins never clip off small screens.
- **Screen Densities:** All custom icons, borders, radii, and map painters are vector/logical-pixel (`dp`) based, scaling cleanly across `mdpi` (`1x`), `xhdpi` (`2x`), `xxhdpi` (`3x`), and `xxxhdpi` (`4x`).
- **Safe Areas & Orientation:** Headers guard top notch/status bar (`SafeArea(bottom: false)`); bodies and bottom nav guard gesture bars (`SafeArea(top: false)`). Layouts are portrait-first (`Unspecified` landscape lock).

### 12.2 Web Adaptation Rules (Parent Preview vs. **School Dashboard Web**)
- **Current Web Prototype Breakpoint:** Uses Tailwind `lg:` (`>= 1024px`).
  - Below `1024px` (Mobile Browser): Mobile app fills `w-full h-screen` edge-to-edge.
  - `1024px+` (Desktop/Laptop): `max-w-5xl grid-cols-1 lg:grid-cols-[412px_1fr] gap-8`, centering a `412×780px` (`rounded-[34px] border-[8px]`) mobile frame alongside an Inspector `aside`.
- **Mandatory Rules When Scaling This Design System to the Full `School Dashboard (Web)` & Tablets:**
  1. **Replace Bottom Navigation on Desktop (`>= 1024px`):** Keep the `66px` bottom navigation on mobile browsers (`< 768px`), and promote navigation to a persistent left sidebar (`#173B57` / `#132E47` Navy or `#FFFFFF` / `#132232` card surface using the exact `primarySoft` active pill `radius: 14`) on tablets/desktops.
  2. **Preserve Exact Tokens:** Retain `#173B57`/`#2878A5`, `#F4F7FA`/`#0B1520` canvas, `#FFFFFF`/`#132232` `radius: 18` cards, `1px` `#E2E8F0`/`#24394E` borders, and `StatusBadge` colors unchanged.
  3. **Grid & Data Tables:** Expand single-column mobile card stacks into 2–4 column responsive CSS grids (`gap-4` / `gap-6`) and full-width data tables using the exact `_AttendanceTableCard` header styling (`#F0F4F8`/`#1A2D42`, `12px w700` headers, `#EDF2F7`/`#1E3246` dividers, `tabular-nums`).
  4. **Touch vs. Pointer:** Maintain `min-h-[44px–48px]` on interactive buttons/table actions so tablet touchscreens and desktop mouse users share consistent hit targets.

---

## 13. Technical Design Reference

### 13.1 Exact File Inventory (Parent App Reference)

| Layer | Flutter Paths (`lib/` & `test/`) | Web Preview Paths (`src/`) |
| :--- | :--- | :--- |
| **Root & Config** | `lib/main.dart`, `lib/app/app.dart`, `lib/app/app_config.dart`, `lib/app/app_routes.dart`, `lib/app/app_scope.dart` | `index.html`, `src/main.tsx`, `src/App.tsx`, `src/index.css` |
| **Theme & Tokens** | `lib/core/theme/app_colors.dart`, `lib/core/theme/app_text_styles.dart`, `lib/core/theme/app_theme.dart`, `lib/core/utils/greeting_helper.dart` | `src/index.css` + Tailwind utility tokens inline per component |
| **Models / Types** | `lib/data/models/*.dart` (`app_notification`, `attendance_record`, `bus_stop`, `child_student`, `notification_preferences`, `parent_profile`) | `src/types/parentApp.ts` |
| **Dummy Data & Repos** | `lib/data/dummy_data/parent_dummy_data.dart`, `lib/data/repositories/*.dart` | `src/data/dummyData.ts` |
| **State Controller** | `lib/features/home/controllers/parent_app_controller.dart` | `src/App.tsx` (React state hooks) |
| **Shared Components** | `lib/shared/components/main_shell_screen.dart`, `lib/shared/widgets/app_state_widgets.dart`, `lib/shared/widgets/child_selector_dropdown.dart`, `lib/shared/widgets/status_badge.dart`, `lib/features/bus_details/widgets/demo_tracking_map.dart` | `src/components/AppStateViews.tsx`, `src/components/ChildSelector.tsx`, `src/components/DemoTrackingMap.tsx`, `src/components/SoothingScrollArea.tsx`, `src/components/StatusBadge.tsx` |
| **Screens** | `lib/features/home/screens/home_screen.dart`, `lib/features/home/widgets/child_bus_card.dart`, `lib/features/bus_details/screens/bus_details_screen.dart`, `lib/features/stop_selection/screens/stop_selection_screen.dart`, `lib/features/attendance/screens/attendance_screen.dart`, `lib/features/settings/screens/settings_screen.dart`, `lib/features/settings/screens/notification_settings_screen.dart`, `lib/features/notifications/screens/notifications_screen.dart` | `src/screens/HomeScreen.tsx`, `src/screens/BusDetailsScreen.tsx`, `src/screens/StopSelectionScreen.tsx`, `src/screens/AttendanceScreen.tsx`, `src/screens/SettingsScreen.tsx`, `src/screens/NotificationSettingsScreen.tsx`, `src/screens/NotificationsScreen.tsx` |
| **Tests** | `test/parent_app_test.dart` | `npm run build` & `npm run lint` (`tsc --noEmit`) |

### 13.2 Key Theme & Component Code Snippets

#### Flutter: Light & Dark Palette + Theme (`lib/core/theme/app_colors.dart` & `app_theme.dart`)
```dart
static const double cardRadius = 18.0;
static const double innerRadius = 12.0;
static const double minTouchTarget = 48.0;

// Brightness-aware access inside any widget:
final colors = AppColors.of(context);
```

#### Flutter: Page Transition (`lib/app/app_routes.dart`)
```dart
PageRouteBuilder<T>(
  transitionDuration: const Duration(milliseconds: 360),
  reverseTransitionDuration: const Duration(milliseconds: 280),
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutQuart,
      reverseCurve: Curves.easeInOutCubic,
    );
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.03),
          end: Offset.zero,
        ).animate(curved),
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.988, end: 1.0).animate(curved),
          child: child,
        ),
      ),
    );
  },
)
```

#### Web CSS Baseline (`src/index.css`)
```css
@import "tailwindcss";
@custom-variant dark (&:where(.dark, .dark *));

@layer base {
  body {
    font-family: "Plus Jakarta Sans", -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
    background-color: #EEF2F6;
    color: #263746;
    transition: background-color 240ms ease, color 240ms ease;
  }
  .dark body {
    background-color: #070E17;
    color: #F1F5F9;
  }
}
```

---

## 14. Quick-Reference Design Tokens (Copy-Paste Ready)

Another developer or AI assistant can copy this single token block into the **Bus App**, **Fleet Manager App**, or **School Dashboard (Web)** to ensure 100% visual consistency across the entire School Bus Tracking System.

```json
{
  "brand": {
    "appNamePrefix": "SafeRide",
    "fontFamilyWeb": "\"Plus Jakarta Sans\", -apple-system, BlinkMacSystemFont, \"Segoe UI\", sans-serif",
    "fontFamilyFlutter": "System Default (Roboto / SF Pro)"
  },
  "colors": {
    "light": {
      "primary": "#173B57",
      "primaryLight": "#215176",
      "primarySoft": "#EAF0F5",
      "secondary": "#2878A5",
      "secondaryLight": "#3A92C2",
      "secondarySoft": "#E8F3FA",
      "background": "#F4F7FA",
      "webOuterBackground": "#EEF2F6",
      "card": "#FFFFFF",
      "surfaceSubtle": "#F0F4F8",
      "heading": "#173B57",
      "textPrimary": "#263746",
      "textSecondary": "#718096",
      "textOnDark": "#FFFFFF",
      "textOnDarkMuted": "#C5D5E4",
      "border": "#E2E8F0",
      "divider": "#EDF2F7",
      "shadow": "rgba(23, 59, 87, 0.07)",
      "success": { "fg": "#16A34A", "bg": "#ECFDF5", "border": "#BBF7D0" },
      "dropped": { "fg": "#2878A5", "bg": "#EFF6FF", "border": "#BFDBFE" },
      "warning": { "fg": "#D97706", "bg": "#FFFBEB", "border": "#FDE68A" },
      "error": { "fg": "#DC2626", "bg": "#FEF2F2", "border": "#FECACA" },
      "neutral": { "fg": "#718096", "bg": "#F0F4F8", "border": "#E2E8F0" },
      "map": {
        "land": "#F8FAFC",
        "block": "#EAF0F6",
        "park": "#E3F2EA",
        "road": "#FFFFFF",
        "roadOutline": "#D9E2EC",
        "routeLine": "#2878A5"
      }
    },
    "dark": {
      "primary": "#132E47",
      "primaryLight": "#1E4466",
      "primarySoft": "#1A334A",
      "secondary": "#3A92C2",
      "secondaryLight": "#5EB0DE",
      "secondarySoft": "#16324A",
      "background": "#0B1520",
      "webOuterBackground": "#070E17",
      "card": "#132232",
      "surfaceSubtle": "#1A2D42",
      "heading": "#E2ECF5",
      "textPrimary": "#F1F5F9",
      "textSecondary": "#94A3B8",
      "textOnDark": "#FFFFFF",
      "textOnDarkMuted": "#B8CCE0",
      "border": "#24394E",
      "divider": "#1E3246",
      "shadow": "rgba(0, 0, 0, 0.25)",
      "success": { "fg": "#4ADE80", "bg": "#123225", "border": "#1F533C" },
      "dropped": { "fg": "#60B4E8", "bg": "#142D44", "border": "#234D73" },
      "warning": { "fg": "#FBBF24", "bg": "#332611", "border": "#5C421A" },
      "error": { "fg": "#F87171", "bg": "#381A1D", "border": "#63292F" },
      "neutral": { "fg": "#94A3B8", "bg": "#1A2D42", "border": "#24394E" },
      "map": {
        "land": "#0F1C2B",
        "block": "#16273A",
        "park": "#132D2B",
        "road": "#2D455E",
        "roadOutline": "#22364C",
        "routeLine": "#4FAEE3"
      }
    }
  },
  "typography": {
    "metricValue": { "size": 26, "weight": 700, "lineHeight": 1.15, "letterSpacing": -0.5, "tabular": true },
    "etaCardMetric": { "size": 22, "weight": 700, "lineHeight": 1.15, "tabular": true },
    "displayLarge": { "size": 24, "weight": 700, "lineHeight": 1.25, "letterSpacing": -0.4 },
    "headerTitle": { "sizeFlutter": 21, "sizeWeb": 20, "weight": 700, "lineHeight": 1.25, "letterSpacing": -0.3 },
    "headingMedium": { "size": 18, "weight": 700, "lineHeight": 1.3, "letterSpacing": -0.2 },
    "cardTitle": { "size": 16, "weight": 700, "lineHeight": 1.3 },
    "bodyLarge": { "size": 15, "weight": 500, "lineHeight": 1.45 },
    "buttonLabel": { "size": 15, "weight": 600, "lineHeight": 1.2, "letterSpacing": 0.1 },
    "bodyMedium": { "size": 14, "weight": 400, "lineHeight": 1.45 },
    "tabularMeta": { "size": 13, "weight": 600, "lineHeight": 1.35, "tabular": true },
    "bodyMuted": { "size": 13, "weight": 400, "lineHeight": 1.4 },
    "headerGreeting": { "size": 13, "weight": 500, "lineHeight": 1.3 },
    "caption": { "size": 12, "weight": 500, "lineHeight": 1.35 },
    "labelBadge": { "size": 12, "compactSize": 11.5, "weight": 600, "lineHeight": 1.2, "letterSpacing": 0.1 }
  },
  "spacingAndRadii": {
    "screenHorizontalPadding": 16,
    "cardPadding": 16,
    "cardGap": 14,
    "sectionGap": 22,
    "minTouchTarget": 48,
    "bottomNavHeight": 66,
    "primaryButtonHeight": 50,
    "switchTrack": { "width": 50, "height": 30, "thumb": 24, "padding": 3 },
    "radii": {
      "headerAndSheet": 24,
      "dialog": 20,
      "card": 18,
      "buttonAndDropdown": 14,
      "inputAndControl": 12,
      "badgeAndChip": 10,
      "mapMicroTag": 6
    }
  },
  "animations": {
    "cardPressMs": 180,
    "toggleAndTabIconMs": 200,
    "dialogAndButtonMs": 220,
    "tabFadeAndThemeMs": 240,
    "routeReverseMs": 280,
    "routeForwardMs": 360,
    "etaRefreshSpinMs": 700,
    "loadingPulseMs": 1100,
    "bellPulseMs": 1200,
    "busRouteLoopSec": 10,
    "nearStopIntervalOptionsMinutes": [5, 10, 15, 20, 30]
  }
}
```
