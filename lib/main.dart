import 'package:flutter/material.dart';
import 'package:quote_app/services/quote_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quote App - Async Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const QuoteHomePage(),
    );
  }
}

class QuoteHomePage extends StatefulWidget {
  const QuoteHomePage({super.key});

  @override
  State<QuoteHomePage> createState() => _QuoteHomePageState();
}

class _QuoteHomePageState extends State<QuoteHomePage> {
  final QuoteService _quoteService = QuoteService();

  // State variables
  Quote? _currentQuote;
  List<Quote> _multipleQuotes = [];
  bool _isLoading = false;
  bool _isLoadingMultiple = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    // Memuat quote pertama kali saat aplikasi dibuka
    _loadInitialQuote();
  }

  /// Method untuk memuat quote awal
  /// Mendemonstrasikan async operation di initState
  Future<void> _loadInitialQuote() async {
    await _fetchQuote();
  }

  /// Method untuk mengambil single quote
  /// Mendemonstrasikan Future, async, dan await dengan error handling
  Future<void> _fetchQuote() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Await untuk menunggu hasil dari async operation
      final quote = await _quoteService.fetchRandomQuote();

      setState(() {
        _currentQuote = quote;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  /// Method untuk mengambil multiple quotes secara parallel
  /// Mendemonstrasikan Future.wait
  Future<void> _fetchMultipleQuotes() async {
    setState(() {
      _isLoadingMultiple = true;
      _errorMessage = null;
    });

    try {
      final quotes = await _quoteService.fetchMultipleQuotes(3);

      setState(() {
        _multipleQuotes = quotes;
        _isLoadingMultiple = false;
      });

      // Menampilkan dialog dengan hasil
      _showMultipleQuotesDialog();
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoadingMultiple = false;
      });
    }
  }

  /// Method untuk mengambil quote dengan timeout
  Future<void> _fetchQuoteWithTimeout() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final quote = await _quoteService.fetchQuoteWithTimeout(
        timeout: Duration(seconds: 5),
      );

      setState(() {
        _currentQuote = quote;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  /// Menampilkan dialog dengan multiple quotes
  void _showMultipleQuotesDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('3 Random Quotes'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: _multipleQuotes.map((quote) {
              return Card(
                margin: EdgeInsets.only(bottom: 16),
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '"${quote.text}"',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        '- ${quote.author}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Center(
          child: _isLoading
              ? CircularProgressIndicator()
              : _errorMessage != null
                  ? Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline, size: 64, color: Colors.red),
                          SizedBox(height: 16),
                          Text(
                            'Error loading quote',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            _errorMessage!,
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: _fetchQuote,
                            icon: Icon(Icons.refresh),
                            label: Text('Try Again'),
                          ),
                        ],
                      ),
                    )
                  : _currentQuote != null
                      ? Container(
                          margin: EdgeInsets.all(24),
                          padding: EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Quote text
                              Text(
                                _currentQuote!.text,
                                style: TextStyle(
                                  fontSize: 18,
                                  height: 1.6,
                                  color: Colors.black87,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              SizedBox(height: 24),

                              // Author
                              Text(
                                '— ${_currentQuote!.author}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 16),

                              // Hashtags (dari API)
                              if (_currentQuote!.tags.isNotEmpty)
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: _currentQuote!.tags
                                      .map((t) => _buildHashtag('#$t'))
                                      .toList(),
                                ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: EdgeInsets.all(24),
                          child: Text(
                            'Press the button to load a quote',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _isLoading ? null : _fetchQuote,
        backgroundColor: Colors.blue,
        child: Icon(Icons.refresh, color: Colors.white),
      ),
    );
  }

  Widget _buildHashtag(String tag) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        tag,
        style: TextStyle(
          fontSize: 12,
          color: Colors.blue[700],
        ),
      ),
    );
  }
}



