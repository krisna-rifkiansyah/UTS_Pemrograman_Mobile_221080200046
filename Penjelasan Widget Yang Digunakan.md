Penjelasan Widget Lengkap Proyek "MyShop Mini"

Proyek ini menggunakan berbagai widget, mulai dari yang dasar hingga yang canggih dari package eksternal. Berikut adalah rincian fungsionalnya:

A.  Widget State Management (Provider)
Widget ini adalah "otak" yang mengelola data aplikasi Anda secara terpusat.
1.  MultiProvider (dari provider)
    Lokasi: lib/main.dart
    Fungsi: Membungkus seluruh aplikasi untuk "menyediakan" beberapa model data (CartModel, FavoritesModel) ke seluruh widget di bawahnya. Ini adalah cara agar halaman mana pun bisa mengakses data keranjang atau favorit.
2.  ChangeNotifierProvider (dari provider)
    Lokasi: lib/main.dart
    Fungsi: Secara spesifik, widget inilah yang membuat instance dari CartModel atau FavoritesModel dan mendengarkan jika ada perubahan (saat notifyListeners() dipanggil).
3.  Consumer (dari provider)
    Lokasi: lib/screens/cart_screen.dart, lib/screens/favorites_screen.dart, lib/screens/main_navigation_screen.dart, dll.
    Fungsi: Membungkus bagian UI yang perlu berubah ketika data di provider (misal: CartModel) berubah. Contoh: Saat Anda menambah barang, Consumer di CartScreen otomatis membangun ulang UI untuk menampilkan daftar baru dan total harga baru.
4.  Provider.of<T>(context, listen: false)
    Lokasi: lib/screens/product_detail_screen.dart, lib/widgets/product_card.dart
    Fungsi: Ini bukan widget, tapi sebuah method. Digunakan di dalam fungsi seperti onPressed untuk memanggil fungsi di provider (misal: cart.add(product)) tanpa perlu membangun ulang UI saat itu juga.

B.  Widget Struktur & Navigasi
Widget ini membangun "kerangka" aplikasi dan halaman Anda.
1.  MaterialApp
    : lib/main.dart
    Fungsi: Widget akar dari aplikasi. Mengatur tema global (warna, font), halaman awal (home), dan sistem navigasi Flutter.
2.  Scaffold
    Lokasi: lib/screens/home_screen.dart, lib/screens/cart_screen.dart, dll.
    Fungsi: Kerangka dasar untuk setiap halaman. Menyediakan slot untuk appBar (bilah atas), body (konten utama), dan bottomNavigationBar (bilah navigasi bawah).
3.  AppBar
    Lokasi: lib/screens/home_screen.dart, lib/screens/cart_screen.dart, dll.
    Fungsi: Bilah atas halaman. Kita menggunakannya untuk menampilkan judul halaman (title) dan tombol aksi (actions) seperti tombol cari atau hapus semua.
4.  BottomNavigationBar
    Lokasi: lib/screens/main_navigation_screen.dart
    Fungsi: Bilah navigasi bawah dengan 3 tab (Utama, Favorit, Keranjang). Mengelola tab mana yang sedang aktif (currentIndex).
5.  IndexedStack
    Lokasi: lib/screens/main_navigation_screen.dart
    Fungsi: Digunakan bersama BottomNavigationBar. IndexedStack menyimpan ketiga halaman utama (Home, Favorites, Cart) di memori dan hanya menampilkan satu halaman yang sesuai dengan index yang dipilih. Kelebihannya, state (seperti posisi scroll) di halaman yang tidak aktif tetap terjaga.

C.  Widget Tata Letak (Layout)
Widget ini mengatur bagaimana widget lain disusun di layar.
1.  Column
    Fungsi: Menyusun widget-widget anaknya secara vertikal (dari atas ke bawah).
2.  Row
    Fungsi: Menyusun widget-widget anaknya secara horizontal (dari kiri ke kanan).
3.  Stack
    Lokasi: lib/screens/product_detail_screen.dart, lib/screens/main_navigation_screen.dart
    Fungsi: Menumpuk widget-widget di atas satu sama lain. Sempurna untuk membuat UI yang kompleks seperti lencana notifikasi di atas ikon keranjang, atau menumpuk panel detail produk di atas gambar produk.
4.  Positioned
    Lokasi: lib/screens/product_detail_screen.dart
    Fungsi: Digunakan di dalam Stack untuk mengatur posisi widget anak secara presisi (misal: "10 piksel dari atas", "di tengah bawah").
5.  SizedBox
    Fungsi: Widget "kotak kosong" yang tak terlihat. Paling sering digunakan untuk memberi jarak (spasi) antar widget, baik secara height (vertikal) maupun width (horizontal).
6.  Padding
    Fungsi: Memberi jarak (ruang kosong) di sekeliling widget anaknya.
7.  Expanded
    Fungsi: Digunakan di dalam Column atau Row. Memaksa widget anaknya untuk mengisi semua sisa ruang yang tersedia di sumbu utama.
8.  SingleChildScrollView
    Lokasi: lib/screens/product_detail_screen.dart
    Fungsi: Membuat konten di dalamnya (biasanya Column) bisa di-scroll jika kontennya lebih panjang dari layar.
9.  CustomScrollView / SliverToBoxAdapter
    Lokasi: lib/screens/home_screen.dart
    Fungsi: Sistem scroll yang lebih canggih. CustomScrollView menggunakan sliver untuk menciptakan efek scroll yang kompleks. SliverToBoxAdapter adalah cara mudah untuk menempatkan widget biasa (non-sliver) di dalam CustomScrollView.
10. GridView.builder
    Lokasi: lib/screens/product_list_screen.dart
    Fungsi: Membuat tata letak grid (misal: 2 kolom) secara efisien. Versi .builder sangat hemat memori karena hanya me-render item yang terlihat di layar.
11. ListView.builder
    Lokasi: lib/screens/home_screen.dart (untuk kategori & produk horizontal), lib/screens/cart_screen.dart
    Fungsi: Membuat daftar item yang bisa di-scroll. Digunakan untuk daftar vertikal (di keranjang) dan horizontal (di home) secara efisien.

D.  Widget Tampilan & Interaktif
Widget ini adalah yang dilihat dan berinteraksi dengan pengguna.
1.  Container
    Fungsi: Widget "kotak" yang sangat serbaguna. Bisa diberi color, padding, margin, borderRadius (sudut tumpul), boxShadow (bayangan), image (gambar latar), dll. Sangat fundamental untuk desain kustom.
2.  Card
    Fungsi: Sebuah Container khusus yang sudah memiliki elevation (bayangan) dan borderRadius (sudut tumpul) bawaan, sesuai dengan standar Material Design. Digunakan untuk membungkus ProductCard, item di keranjang, dll.
3.  Text
    Fungsi: Menampilkan teks. Diberi gaya menggunakan style: Theme.of(context).textTheme...
4.  Icon
    Fungsi: Menampilkan ikon. Datanya berasal dari IconData (misal: Icons.shopping_cart).
5.  InkWell
    Fungsi: Membuat widget anaknya (misal: Card atau Container) bisa di-klik (onTap) dan memberikan efek riak (ripple) saat disentuh.
6.  ElevatedButton / IconButton / TextButton
    Fungsi: Berbagai jenis tombol standar dengan onPressed (aksi saat ditekan).
7.  Navigator
    Fungsi: (Bukan widget, tapi kelas). Digunakan untuk pindah halaman. Navigator.push() untuk ke halaman baru, Navigator.pop() untuk kembali.

E. Widget dari Package Eksternal
Widget ini menambahkan fitur canggih yang tidak ada di Flutter bawaan.
1.  GoogleFonts (dari google_fonts)
    Lokasi: lib/main.dart
    Fungsi: Memungkinkan kita mengunduh dan menggunakan ratusan font (seperti "Poppins", "Montserrat", "Lato") dengan mudah untuk meningkatkan tipografi aplikasi.
2.  CarouselSlider (dari carousel_slider)
    Lokasi: lib/screens/home_screen.dart
    Fungsi: Membuat slider gambar (carousel) yang bisa auto-play dan digeser. Digunakan untuk menampilkan banner promosi di halaman beranda.
3.  NetworkImage
    Fungsi: (Bukan widget, tapi provider). Digunakan untuk memuat gambar dari URL internet. Kita gunakan di CarouselSlider (meskipun sekarang diganti placeholder placehold.co).
