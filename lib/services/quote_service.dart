import 'dart:convert';
import 'package:http/http.dart' as http;

/// Model untuk merepresentasikan quote
class Quote {
  final String text;
  final String author;

  Quote({
    required this.text,
    required this.author,
  });

  /// Factory constructor untuk membuat Quote dari JSON
  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['content'] ?? json['text'] ?? json['quote'] ?? 'No quote available',
      author: json['author'] ?? 'Unknown',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'author': author,
    };
  }
}

/// Service untuk mengambil quotes dari API
class QuoteService {

  // Satu-satunya endpoint API yang digunakan aplikasi (Quotable)
  static const String apiUrl = 'https://api.quotable.io/random';

  /// Mengambil quote random secara asynchronous
  /// Mendemonstrasikan penggunaan Future, async, dan await
  Future<Quote> fetchRandomQuote() async {
    try {
      // Simulasi delay untuk mendemonstrasikan async operation
      await Future.delayed(Duration(milliseconds: 500));

      // Hanya gunakan satu API
      final response = await http
          .get(
            Uri.parse(apiUrl),
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          )
          .timeout(Duration(seconds: 10));

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Quote.fromJson(jsonData);
      }

      throw Exception('Failed to load quote (status: ${response.statusCode})');
    } catch (e) {
      throw Exception('Error fetching quote: $e');
    }
  }

  /// Mengambil multiple quotes secara concurrent
  /// Mendemonstrasikan Future.wait untuk parallel async operations
  Future<List<Quote>> fetchMultipleQuotes(int count) async {
    try {
      // Membuat list of futures
      List<Future<Quote>> futures = [];

      for (int i = 0; i < count; i++) {
        futures.add(fetchRandomQuote());
      }

      // Menunggu semua futures selesai secara parallel
      final quotes = await Future.wait(futures);
      return quotes;
    } catch (e) {
      throw Exception('Error fetching multiple quotes: $e');
    }
  }

  /// Mengambil quote dengan timeout
  /// Mendemonstrasikan timeout handling
  Future<Quote> fetchQuoteWithTimeout({Duration timeout = const Duration(seconds: 10)}) async {
    try {
      return await fetchRandomQuote().timeout(
        timeout,
        onTimeout: () {
          throw Exception('Request timeout');
        },
      );
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
