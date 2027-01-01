# Project Overview: KHIZANA  - Luxury Caftan & Occasion-Wear Rental App

## 1. Vision & Domain
- **App Name:** KHIZANA  - Luxury 5-Star Moroccan Boutique & Victorian-inspired Virtual Showroom.
- **Core Purpose:** Exclusively for **renting (Location uniquement - NO sales)** traditional Moroccan caftans and formal occasion wear (weddings, engagements, henna, birthdays, galas) for women and men.
- **Experience Goal:** Realistic, immersive 5-star boutique atmosphere from app launch to fitting appointment.
- **Target Market:** Morocco (Currency: MAD / DH, UI Language: French with Moroccan cultural context).

## 2. Tech Stack & Architecture
- **Framework:** Flutter (Material 3, clean modular architecture).
- **Backend & Real-Time Sync:** Firebase (mandatory to sync stock and appointments across 2 devices: Client phone & Boutique phone):
  - `Firebase Authentication`: Email/Password login with role-based routing (`client` vs `boutique`).
  - `Cloud Firestore`: Real-time database for inventory, rental bookings, 3-day rental blocks + 1-day pressing buffer, and condition reports.
  - `Firebase Storage`: High-resolution outfit layers, accessory PNGs, and condition proof photos.
  - `Firebase Cloud Messaging (FCM)`: Push notifications (24h appointment reminders for clients, overdue return alerts for boutique).
- **Local Storage:** `SharedPreferences` ONLY for lightweight UI preferences (never for auth roles or shared stock).

## 3. Visual Identity & UI/UX Guidelines
- **Color Palette:**
  - Deep Emerald Green: `#1B4332` (Primary boutique background)
  - Rich Plum: `#6B2143` (Secondary luxury accent)
  - Metallic Gold: `#D4AF37` / `#C8A24A` (Borders, Victorian ornaments, key/arch accents)
  - Soft Cream / Ivory: `#FAF7F0` / `#FBF7F2` (Cards & surfaces)
- **Typography:** Elegant serif for titles/headers (e.g., Playfair Display / Cinzel) paired with clean sans-serif for body/UI (Poppins).
- **Key Custom Animations & Screens:**
  1. **5-Star Boutique Doors (Splash):** Animated double ornate doors opening inward upon launch/tap.
  2. **Luxury Reception (Login):** Boutique lobby background with email/password login routing automatically by user role.
  3. **Victorian Scroll Modal (Register & Forgot Password):** Unrolls vertically like an antique parchment scroll with a wax seal when opened, and rolls back up upon submission/close.
  4. **Interactive Dressing Room (Wardrobe):** Filter by Gender, Occasion, Size, and Event Date (showing real-time availability and next available date if rented).
  5. **2.5D Virtual Fitting Room (Cabine d'Essayage):** Layered transparent PNG composition (NOT heavy 3D) allowing users to customize mannequin height, body build, skin tone, hair/hijab (zief) options for women, and mix-and-match shoes, bags, and accessories with live item-by-item + deposit (caution) pricing.
  6. **Boutique Bag Animation & RDV:** Animated motion placing selected items into a branded boutique shopping bag, followed by shop info (GPS, phone) and in-store fitting appointment booking (with cancellation & 24h FCM reminder).

## 4. Core Business Rules (Rental Logic)
- **Rental Duration & Buffer:** Every confirmed rental automatically blocks the item for **3 rental days** (day before, event day, day after) + **1 mandatory cleaning/pressing day** (4 days total).
- **Digital Condition Report (État des lieux numérique):** Before handover, boutique staff uploads timestamped photos of the outfit; client confirms condition in-app along with deposit (caution) tracking to prevent disputes upon return.
- **AI Stylist Helper:** Suggests matching shoe, bag, and hijab colors based on the selected caftan.
- **Look Sharing:** Generates a shareable image card of the styled mannequin for WhatsApp/social sharing.

## 5. Boutique (Admin) Role Features
- Dashboard showing today's fittings, active rentals, and returns due.
- Inventory CRUD (add/edit/delete outfits & accessories) with status filters (`Disponible`, `En location`, `Au pressing`).
- Analytics & History: Most rented outfits, revenue stats, and overdue return alerts with direct call button.

## 6. Coding Standards for AI Assistance
- Always write clean, well-structured, production-ready Dart/Flutter code using null safety.
- Separate UI widgets, state management, and Firebase services into clean folders (`models/`, `services/`, `screens/`, `widgets/`, `theme/`).
- Prioritize smooth animations (`AnimationController`, `Hero`, `InteractiveViewer`) and responsive mobile layouts.
- Never include purchase/buy flows—keep all business logic strictly focused on rentals and fitting appointments.
