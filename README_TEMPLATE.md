# GameQh Template Dokumentasi Interaksi

Dokumentasi sistem interaksi dan inventory untuk project **GameQh (Godot 3.5)**. Sistem menggunakan base class `Interactable.gd` dan Group `interactable`, dengan input interaksi `[E]`.

## Daftar fitur

| Fitur / Tipe Objek | Script yang Dipakai | Scene | Cara Setup di Godot | Fungsi |
| :--- | :--- | :--- | :--- | :--- |
| **Base Interactable** | `addons/Interactable.gd` | — | Tempel di objek, isi `Interact Text`; objek otomatis masuk Group `interactable`. | Dasar sistem interaksi `[E]`. |
| **Pintu Biasa** | `scripts/interactables/Door.gd` | `scenes/interactables/Door.tscn` | Butuh child `MeshInstance`, `StaticBody/CollisionShape`, dan `AnimationPlayer`. Buat animasi bernama `Buka` dan `Tutup`; opsional isi `Sound Open` dan `Sound Close`. | Animasi buka-tutup pintu. |
| **Pintu Terkunci** | `scripts/interactables/LockedDoor.gd` | Duplikat scene Door lalu ganti script root. | Sama seperti Pintu, lalu isi `Required Key ID` sesuai `Item ID` kunci. | Memeriksa inventory sebelum pintu dibuka. |
| **Item Pickup** | `scripts/interactables/Pickup.gd` | `scenes/interactables/Pickup.tscn` | Isi `Item Name` dan `Item ID` unik. Aktifkan `Single Use` pada base Interactable bila diperlukan. | Menambahkan ID ke `GameManager.inventory`, lalu menghapus pickup. |
| **Layar TV/Laptop** | `scripts/interactables/TVScreen.gd` | `scenes/interactables/TV_UI.tscn` | Isi `Ui Scene Path` dengan scene TV UI. Scene UI menggunakan `scripts/TV_UI.gd`. | Memunculkan UI 2D dan melepas mouse; UI dapat ditutup dengan tombol Tutup atau Escape. |
| **Kubus Deskripsi** | Script kustom yang extends `res://addons/Interactable.gd` | Scene objek sendiri | Buat script turunan dan override fungsi `on_interact(player)`. | Menampilkan dialog, teks, atau aksi khusus. |

## Cara memakai inventory dan pintu berkunci

1. Pastikan `GameManager` terdaftar sebagai Autoload dengan nama **GameManager**.
2. Pasang `Pickup.gd` pada objek pickup. Beri `Item ID`, misalnya `key_door_1`.
3. Pasang `LockedDoor.gd` pada root pintu dan set `Required Key ID` ke nilai yang sama, yaitu `key_door_1`.
4. Saat pemain mengambil pickup, ID item disimpan di `GameManager.inventory`.
5. Saat pemain berinteraksi dengan pintu, script memanggil `GameManager.has_item()` untuk memeriksa kunci.

## Cara memakai TV UI

1. Pastikan scene `scenes/interactables/TV_UI.tscn` tersedia.
2. Pasang `TVScreen.gd` pada objek TV atau laptop.
3. Atur properti `Ui Scene Path` ke `TV_UI.tscn`.
4. Interaksi pertama membuka UI. Tombol **Tutup** atau tombol **Escape** mengirim signal `closed` dan menutup UI.

## Catatan setup

- Gunakan sintaks Godot **3.5**: `Spatial`, `KinematicBody`, `yield`, `instance()`, dan `onready`.
- Objek yang bisa diinteraksi harus memakai base class `Interactable.gd` atau script turunannya.
- Pastikan nama node pada scene sesuai dengan path yang dipakai script.
- Scene Door menyediakan node AnimationPlayer, tetapi animasi `Buka` dan `Tutup` perlu dibuat di editor Godot.
- Scene TV UI menyediakan TextureRect kosong; atur texture dari Inspector atau melalui script sesuai kebutuhan.
