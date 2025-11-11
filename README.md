# 📝 Flutter To-Do App (Hive Local Storage)

A clean, elegant, and responsive **Flutter To-Do App** built using **Hive** for local storage and **Provider** for state management.  
This app demonstrates how to perform CRUD (Create, Read, Update, Delete) operations, handle offline data, and build a modern UI with animations — all in Flutter.

---

## 🌟 Features

✅ **Add / Edit / Delete Tasks**  
Easily create new tasks, edit existing ones, and delete completed or unwanted ones.

✅ **Local Data Storage (Offline Ready)**  
All tasks are stored locally using **Hive**, so your data stays even when the app restarts.

✅ **Mark Tasks as Completed**  
Tap on the checkbox to mark a task as done. Completed tasks automatically appear styled with a strikethrough.

✅ **Search Functionality**  
Quickly search for any task by title or description.

✅ **Smooth Animations & UI**  
Built with `animations` package and Material 3 design for fluid transitions and a polished look.


✅ **Modern UX**
- Material 3 styling  
- Soft cards and shadows  
- Slide-to-delete gesture  
- Floating Add Button with open-container animation  

---

## 🧰 Tech Stack

| Technology | Use |
|-------------|-----|
| **Flutter** | Cross-platform UI framework |
| **Hive** | Lightweight local NoSQL database |
| **Provider** | State management |
| **animations** | Material motion transitions |
| **Dart** | Programming language |

---

## 📁 Folder Structure

lib/
├─ main.dart # Entry point
├─ models/
│ └─ task.dart # Task model + Hive adapter
├─ providers/
│ └─ task_provider.dart # State management logic
├─ services/
│ └─ hive_service.dart # Local database setup
├─ screens/
│ ├─ home_screen.dart # Main app screen
│ └─ add_edit_task_screen.dart # Add/Edit form
└─ widgets/
└─ task_tile.dart # Task card widget