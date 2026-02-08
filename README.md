# Velocity
**A Minimalist App Launcher & Vault for macOS.**

Developed by **Rushanth Kalaiarasan (@rushk2004)**

Velocity is a lightweight utility designed to declutter your macOS workflow. Instead of digging through a crowded Applications folder or a bloated system Dock, Velocity allows you to "vault" your essential apps into a clean, searchable interface.

| The Vault | Global Search |
|---|---|
| <img src="https://github.com/user-attachments/assets/af88eeb6-d054-4bb5-b2b9-50ab9425a92d" width="346" /> | <img src="https://github.com/user-attachments/assets/97b71db7-a4a5-42cb-9292-73f6f4ac0dd5" width="346" /> |

## ✨ Features
* **The Vault:** A curated, high-access list of your favorite apps.
* **Global Search:** Instantly find any application on your Mac using high-performance Spotlight indexing.
* **Minimalist UI:** Designed purely in SwiftUI to feel like a native part of the macOS ecosystem.
* **Smart Persistence:** Your vault configuration is automatically saved and persists across app restarts.

## 🛠 Tech Stack
* **Language:** Swift 6.0+
* **Framework:** SwiftUI

## 🚀 Getting Started

### Prerequisites
* A Mac running **macOS 13.0 (Ventura)** or later.
* **Xcode 15.0+** installed.

### Installation

1. **Open the project:** Open `Velocity.xcodeproj` in Xcode.

2. **Build and Run:** Select your Mac as the target and press `Command + R`.

## 📖 How to Use

* **Add Apps:** Click the **+** button in the header to enter Search Mode. Start typing any app name and click the orange plus icon to add it to your Vault.
* **Launch:** Click any app in your Vault to open it instantly.
* **Manage:** Click **Edit** to reveal the removal buttons. Click **Done** when you're finished organizing.

## 📁 Project Structure

* `LauncherViewModel.swift`: Manages state, thread-safe filtering, and data persistence.
* `ContentView.swift`: The primary UI, handling the transition between the Vault and Search views.
* `AppIndexer.swift`: Interfaces with the macOS Spotlight API for real-time app discovery.
* `VelocityAppItem.swift`: The core data model conforming to `Codable` and `Identifiable`.

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---
*by [Rushanth Kalaiarasan](https://github.com/rushk2004)*
