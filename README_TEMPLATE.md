# GameQh Template Dokumentasi Interaksi

| Fitur / Tipe Objek | Script yang Dipakai | Cara Setup di Godot | Fungsi |
| :--- | :--- | :--- | :--- |
| **Base Interactable** | `addons/Interactable.gd` | Tempel di objek, isi `Interact Text` | Pajangan / dasar sistem `[E]`. |
| **Pintu Biasa** | `scripts/interactables/Door.gd` | Butuh child: `MeshInstance`, `StaticBody`, `AnimationPlayer` (animasi: `Buka`, `Tutup`) | Animasi buka-tutup pintu. |
| **Pintu Terkunci** | `scripts/interactables/LockedDoor.gd` | Sama seperti Pintu, tapi isi `Required Key ID` (misal: `key_besi`) | Cek inventory. Gak bisa dibuka tanpa kunci. |
| **Item Pickup** | `scripts/interactables/Pickup.gd` | Isi `Item Name` dan `Item ID` (kode unik). Centang `Single Use` | Masuk ke `GameManager.inventory` lalu hancur. |
| **Layar TV/Laptop** | `scripts/interactables/TVScreen.gd` | Isi `Ui Scene Path` dengan scene UI (CanvasLayer). | Memunculkan UI 2D (CCTV/video) dan melepas mouse. |
| **Kubus Deskripsi** | Bikin script baru `extends "res://addons/Interactable.gd"` | Override fungsi `on_interact()` | Tampilkan dialog / teks. |
