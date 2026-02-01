# Quick Order – Product Search & Cart (UIKit)

A small UIKit-based iOS demo app that allows pharmacy staff to quickly search products, filter by category, and create a quick order.

This project is implemented with clean AutoLayout (code-only) and MVVM separation, following middle–senior iOS standards.

---

## 📱 Features

- Product list displaying:
  - Product name
  - Category
  - Price
  - “Rx” badge for prescription products
- Search by product name (case-insensitive)
  - Debounced (300ms) to avoid excessive reloads
- Filter by category using UISegmentedControl
- Quantity control per product (+ / –)
  - Minimum: 0
  - Maximum: 99
- Dynamic cell height using AutoLayout
- Safe handling for empty data and fast user interaction

---

## 🛠 Tech Stack

- Language: Swift
- UI Framework: UIKit
- Architecture: MVVM
- Layout: AutoLayout (programmatic, no Storyboard/XIB)
- Minimum iOS version: iOS 13+

---

## 📂 Project Structure
QuickOrder
├── Models
│ └── Product.swift
├── Services
│ └── ProductService.swift
├── Utils
│ └── Debouncer.swift
├── ViewModel
│ └── ProductListViewModel.swift
├── View
│ └── ProductCell.swift
└── ViewController
└── ProductListViewController.swift
