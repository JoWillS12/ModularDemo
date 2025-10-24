//
//  READ.swift
//  ModularDemo
//
//  Created by jowill on 24/10/25.
//


// MARK: - Gambaran Umum
// Proyek ini menggunakan pendekatan modular di mana setiap fitur dibuat terpisah
// sebagai Swift Package. Contohnya, modul OnBoardFeature dan LoginFeature dibuat
// sendiri, sementara project utama hanya berperan sebagai container dan pengatur
// navigasi antar modul. Arsitektur ini menggunakan pola Coordinator untuk mengatur
// alur antar layar tanpa NavigationLink secara langsung.


// MARK: - Langkah Awal Pembuatan
// Pertama, buat project utama baru di Xcode dengan interface SwiftUI dan beri nama ModularDemo.
// Setelah itu, buat folder baru di luar project utama untuk setiap fitur seperti Core,
// OnBoardFeature, dan LoginFeature. Pastikan folder ini sejajar dengan project utama,
// bukan di dalamnya.
//
// Selanjutnya, jadikan setiap folder sebagai Swift Package dengan klik kanan dan pilih
// "New Swift Package". Xcode akan membuat file Package.swift serta folder Sources yang
// berisi file utama seperti OnBoardView.swift.
//
// Setelah package selesai dibuat, tambahkan semua package tersebut ke dalam project utama
// lewat tab “Package Dependencies”. Pilih “Add Local Package” dan arahkan ke setiap modul.
//
// Terakhir, buka tab Build Phases di target utama, lalu tambahkan setiap modul ke bagian
// “Link Binary With Libraries”. Langkah ini penting agar tidak muncul error seperti
// "no such module" saat proses build.


// MARK: - Konsep Navigasi (Coordinator)
// Navigasi diatur dengan sebuah class bernama AppCoordinator. Coordinator menyimpan
// status global currentFlow yang menentukan tampilan aktif di aplikasi. Saat currentFlow
// berubah, SwiftUI otomatis menampilkan view baru sesuai state tersebut.
//
// Contoh alur navigasi: OnBoardView → LoginView → HomeView
// Enum AppFlow berisi daftar state seperti .onboarding, .login, dan .home.
// ContentView membaca state tersebut dan menampilkan view yang sesuai.
//
// Dengan cara ini, tidak ada NavigationLink antar view. Semua navigasi dikontrol
// secara deklaratif melalui perubahan state di AppCoordinator.


// MARK: - Hubungan Antar Modul
// Setiap modul hanya menangani satu fitur spesifik.
// Modul OnBoardFeature hanya berisi logika onboarding,
// modul LoginFeature hanya mengurus proses login,
// dan modul utama bertugas mengatur alur antar modul.
//
// Navigasi antar fitur dikontrol oleh AppCoordinator,
// sedangkan navigasi kecil di dalam fitur diatur langsung di dalam modul tersebut.
// Setiap modul dapat berkomunikasi dengan coordinator melalui closure atau event handler.


// MARK: - Kelebihan
// 1. Struktur modular membuat proyek lebih mudah dikembangkan dan scalable.
// 2. Setiap fitur bisa diuji atau dikerjakan secara terpisah tanpa memengaruhi fitur lain.
// 3. Navigasi terpusat di satu tempat membuat alur aplikasi mudah dipahami.
// 4. Cocok untuk pengembangan tim besar karena tanggung jawab tiap modul jelas.
// 5. Fitur dapat digunakan ulang di proyek lain (reusable).


// MARK: - Kekurangan
// 1. Setup awal lebih rumit karena membutuhkan pengaturan package dan target tambahan.
// 2. Waktu build bisa sedikit lebih lama karena Xcode harus memproses beberapa package.
// 3. Butuh pemahaman baru tentang navigasi berbasis state di SwiftUI.
// 4. Tidak ideal untuk aplikasi kecil atau prototype cepat.


// MARK: - Prinsip Umum
// Navigasi utama antar fitur diatur di AppCoordinator.
// Navigasi internal diatur langsung dalam modul fitur masing-masing.
// Gunakan closure untuk komunikasi antar modul, bukan import langsung antar package.
// Gunakan EnvironmentObject hanya untuk data global seperti session atau konfigurasi umum.
