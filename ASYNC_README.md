# Quote App - Praktikum Async, Future & Await

Aplikasi Flutter untuk praktikum pemrograman asynchronous menggunakan API quote random.

## 📚 Konsep yang Dipelajari

### 1. **Future**
`Future` adalah objek yang merepresentasikan nilai yang akan tersedia di masa depan. Digunakan untuk operasi asynchronous seperti HTTP requests, database queries, atau operasi file I/O.

```dart
Future<Quote> fetchRandomQuote() async {
  // Operasi async yang akan return Quote di masa depan
}
```

### 2. **async**
Keyword `async` digunakan untuk menandai fungsi sebagai asynchronous. Fungsi async selalu return `Future`.

```dart
Future<void> _fetchQuote() async {
  // Kode async di sini
}
```

### 3. **await**
Keyword `await` digunakan untuk menunggu `Future` selesai sebelum melanjutkan eksekusi. Hanya bisa digunakan di dalam fungsi `async`.

```dart
final quote = await _quoteService.fetchRandomQuote();
// Kode setelah ini akan dijalankan setelah quote berhasil diambil
```

### 4. **Future.wait**
Menjalankan multiple async operations secara parallel dan menunggu semuanya selesai.

```dart
Future<List<Quote>> fetchMultipleQuotes(int count) async {
  List<Future<Quote>> futures = [];
  for (int i = 0; i < count; i++) {
    futures.add(fetchRandomQuote());
  }
  return await Future.wait(futures);
}
```

### 5. **Error Handling**
Menggunakan try-catch untuk menangani error pada operasi async.

```dart
try {
  final quote = await _quoteService.fetchRandomQuote();
  // Success handling
} catch (e) {
  // Error handling
  print('Error: $e');
}
```

### 6. **Timeout**
Membatasi waktu tunggu untuk operasi async.

```dart
await fetchRandomQuote().timeout(
  Duration(seconds: 5),
  onTimeout: () {
    throw Exception('Request timeout');
  },
);
```

## 🚀 Cara Menjalankan

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Jalankan aplikasi:**
   ```bash
   flutter run
   ```

## 📁 Struktur Project

```
lib/
├── main.dart                 # Main app & UI
└── services/
    └── quote_service.dart    # Service untuk fetch quotes dari API
```

## 🔧 Fitur Aplikasi

1. **Fetch Random Quote**
   - Mengambil satu quote random dari API
   - Mendemonstrasikan basic async/await

2. **Fetch 3 Quotes (Parallel)**
   - Mengambil 3 quotes secara bersamaan
   - Mendemonstrasikan `Future.wait` untuk parallel execution
   - Menampilkan hasil dalam dialog

3. **Fetch with Timeout**
   - Mengambil quote dengan timeout 5 detik
   - Mendemonstrasikan timeout handling

## 🌐 API yang Digunakan

**Quotable API**: https://api.quotable.io/random

API gratis yang menyediakan quotes inspiratif random tanpa perlu authentication.

**Response format:**
```json
{
  "content": "The quote text",
  "author": "Author name",
  "tags": ["tag1", "tag2"],
  "length": 123
}
```

## 📱 Screenshot Fitur

- Loading state dengan CircularProgressIndicator
- Error state dengan pesan error
- Success state dengan tampilan quote
- Dialog untuk multiple quotes

## 💡 Tips Pembelajaran

1. Perhatikan bagaimana `setState` digunakan untuk update UI setelah async operation
2. Lihat bagaimana loading state dikelola (`_isLoading`, `_isLoadingMultiple`)
3. Pelajari error handling dengan try-catch
4. Bandingkan performa sequential vs parallel execution
5. Eksperimen dengan timeout duration

## 🔍 Kata Kunci

- `Future`: Nilai yang akan tersedia di masa depan
- `async`: Fungsi asynchronous
- `await`: Menunggu Future selesai
- `Future.wait`: Parallel async execution
- `timeout`: Timeout handling
- `try-catch`: Error handling
- `setState`: Update UI state
- `http.get`: HTTP request

## 📝 Catatan

- Aplikasi memerlukan koneksi internet untuk mengambil quotes dari API
- Semua operasi async dilengkapi dengan error handling
- UI responsive dengan loading indicators
- Kode diberi komentar lengkap untuk pembelajaran

## 🎯 Tujuan Pembelajaran

Setelah mempelajari source code ini, Anda akan memahami:
- Cara kerja asynchronous programming di Flutter
- Penggunaan Future, async, dan await
- HTTP request dengan package `http`
- State management dengan setState
- Error handling pada operasi async
- Loading states dan user feedback
- Parallel execution dengan Future.wait

---

**Dibuat untuk**: Praktikum Pemrograman Mobile
**Topik**: Async, Future, dan Await
**Framework**: Flutter
