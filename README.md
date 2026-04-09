# 🚀 Catalyst

### A Smart Hackathon Collaboration Platform

Catalyst is a full-stack application designed to help developers **discover hackathons, form balanced teams, and collaborate effectively** using an intelligent **synergy-based matching system**.

---

## 🌟 Features

### 🔐 Authentication

* Google Sign-In
* Email/Password login
* Secure authentication using Firebase

---

### 👤 User Profiles

* Personal & academic details
* GitHub integration
* Skills with rating system
* Experience, availability, and commitment tracking
* Skill DNA & Synergy Score

---

### 🏠 Home (Admin Feed)

* Admin-controlled posts
* Hackathons, events, and announcements
* Structured and moderated content system

---

### 👥 Community

* View **current and past teams**
* Team Dashboard includes:

  * Members
  * Real-time chat
  * Timeline tracking

---

### 🧠 Team Progress System *(Core Feature)*

**Leaders can:**

* Create tasks
* Assign members
* Set deadlines & priorities

**Members can:**

* Update task status

**Includes:**

* Task tracking:

  * Not Started
  * In Progress
  * Completed
* Progress bar (% completion)
* Real-time notifications

---

### 🏆 Arena (Hackathon Hub)

* **Active Hackathons** → Join/Create teams
* **Upcoming Hackathons** → Set reminders
* **Past Hackathons** → View results

---

### 🤝 Team System

* Create teams with required roles
* Unique join code system
* AI-based team recommendations
* Lifecycle tracking: **Active → Past**

---

### 🎯 Quest System

* Gamified in-app tasks
* Earn XP and badges
* Tracks engagement and activity

---

### 🔔 Notifications

* 🔵 Blue → Normal
* 🌸 Pink → High priority
* Real-time updates

---

## 🧠 Matching Algorithm (USP)

Catalyst uses a **Synergy-Based Matching Algorithm** to form effective teams.

### Factors Considered

* Skill Complementarity (gap-based)
* Time Compatibility
* Commitment Alignment
* Experience Level

### Formula

```text
Final Score =
  (Skill × 0.5) +
  (Time × 0.2) +
  (Commitment × 0.2) +
  (Experience × 0.1)
```

### 💡 Key Innovation

* Matches users based on **skill gaps**, not similarity
* Provides **explainable recommendations**

---

## 🏗️ Tech Stack

### Frontend

* Flutter (Dart)
* Riverpod (State Management)
* GoRouter (Routing)

### Backend

* Dart Frog (APIs + WebSockets)

### Database & Services

* Firebase Firestore
* Firebase Authentication
* Firebase Cloud Messaging
* Firebase Storage

### Networking & Models

* Dio + Retrofit
* Freezed + JsonSerializable

### AI

* Gemini 1.5 Flash (team recommendations)

---

## 🎨 UI/UX Design System

### Color Palette

* `#C4E4FF` → Primary (backgrounds)
* `#D895DA` → Secondary
* `#D6589F` → Accent
* `#D20062` → Highlight (rare use)

### Design Features

* Light & Dark Mode
* Gradient-based UI
* Smooth animations

---

## 🔥 Firebase Schema Overview

### Collections

* `users`
* `teams`
* `hackathons`
* `joinRequests`

### Subcollections

* `users/{id}/skills`
* `users/{id}/notifications`
* `teams/{id}/members`
* `teams/{id}/tasks`
* `teams/{id}/messages`

---

## ⚙️ Setup Instructions

### 1. Clone Repository

```bash
git clone https://github.com/your-username/catalyst.git
cd catalyst
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Setup Firebase

* Create a Firebase project

* Enable:

  * Firestore
  * Authentication
  * Cloud Messaging

* Add config files:

  * `google-services.json` (Android)
  * `GoogleService-Info.plist` (iOS)

---

### 4. Run App

```bash
flutter run
```

---

## 🔐 Security

* Only team leaders can edit team/tasks
* Only admins can post on Home
* Authentication required for all actions

---

## 📈 Future Enhancements

* AI-powered team builder
* Leaderboards & rankings
* GitHub auto-skill extraction
* Portfolio export

---

## 💡 Inspiration

> “Finding the right team is harder than building the project.”

Catalyst is built to solve this exact problem.

---

## 👩‍💻 Authors

* **Hiya Dharwani**
* **Riya Pailwan**
* **Paarth Patil**
* **Shantanu Gaikwad**

---

## 🏁 Final Note

Catalyst is not just a platform—it is a **smart collaboration engine** designed to maximize team efficiency and hackathon success.


