A Flutter application designed for café owners to easily manage customer orders, track sales, and view daily reports.  
This project demonstrates **OOP** and **SOLID principles** with **Cubit (Bloc)** for state management.

---

## 🚀 Features
- **Add Orders**: Create new orders with customer name, drink type, and notes.
- **Orders List**: View all orders with their current status (Pending / Completed).
- **Reports**: 
  - Total number of orders.
  - Pending orders.
  - Completed orders.
  - Top-selling drinks.


---

## 🛠️ Tech Stack
- **Flutter** (UI framework)
- **Dart** (Business logic)
- **Bloc / Cubit** (State management)
- **Repository Pattern** (Separation of concerns)
- **Mock In-Memory Data** (No backend required for demo)


## 📖 OOP & SOLID in Action

- OrderModel → Encapsulation & constructors.

- OrderRepo (abstract class) → Abstraction.

- S (Single Responsibility): Each class has a single responsibility (Orders, Reports).

- O (Open/Closed): Repository can be extended (new reports) without modifying existing code.

- L (Liskov Substitution): Any OrderRepoImpl can replace OrderRepo.

- I (Interface Segregation): UI depends only on what it needs from Repo.

- D (Dependency Inversion): Cubit depends on OrderRepo (abstraction), not OrderRepoImpl directly.



## ⚙️ Installation & Run

- clone the repo
- flutter pub get
- flutter run


## App Screens

<div style= "display : flex ; justify-content: space-between ; margin : 20px 0px">
<img src = "assets/images/Screenshot_1758148485.png" width = "100px">
<img src = "assets/images/Screenshot_1758148506.png" width = "100px">
<img src = "assets/images/Screenshot_1758148511.png" width = "100px">
<img src = "assets/images/Screenshot_1758148516.png" width = "100px">
<img src = "assets/images/Screenshot_1758148792.png" width = "100px">
<img src = "assets/images/Screenshot_1758148800.png" width = "100px">
<img src = "assets/images/Screenshot_1758148892.png" width = "100px">
</div>












