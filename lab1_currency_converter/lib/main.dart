import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Currency Converter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
      ),
      home: const CurrencyConverterPage(),
    );
  }
}

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() =>
      _CurrencyConverterPageState();
}

class _CurrencyConverterPageState
    extends State<CurrencyConverterPage> {
  //controller for the amount TextField
  final TextEditingController _amountController =
  TextEditingController();

  final Map<String, double> _ratesToUSD = {
    'MDL': 0.057,
    'USD': 1.0,
    'EUR': 1.08,
    'RON': 0.216,
    'GBP': 1.27,
  };

  final List<String> _currencies = [
    'MDL',
    'USD',
    'EUR',
    'RON',
    'GBP',
  ];

  String _sourceCurrency = 'MDL';
  String _destCurrency = 'USD';

  double? _convertedAmount;
  String? _errorMessage;

  void _convert() {
    final String input = _amountController.text.trim();

    final double? amount =
    double.tryParse(input.replaceAll(',', '.'));

    setState(() {
      if (amount == null || amount <= 0) {
        _errorMessage =
        'Please enter a valid amount greater than 0.';
        _convertedAmount = null;
        return;
      }

      _errorMessage = null;

      //convert the amount to USD first
      //then convert it to the destination currency
      final double amountInUSD =
          amount * _ratesToUSD[_sourceCurrency]!;

      final double result =
          amountInUSD / _ratesToUSD[_destCurrency]!;

      _convertedAmount = result;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5EEDC),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF5EEDC),
        elevation: 0,
        title: const Text(
          'Currency Converter',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 40),

            //amount input
            TextField(
              controller: _amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: 'Amount',
                hintText: 'Enter amount',
                prefixIcon: const Icon(
                  Icons.payments_outlined,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 24),

            //currency selection
            Row(
              children: [
                Expanded(
                  child: _buildCurrencyDropdown(
                    label: 'From',
                    value: _sourceCurrency,
                    onChanged: (value) {
                      setState(() {
                        _sourceCurrency = value!;
                      });
                    },
                  ),
                ),

                const SizedBox(width: 8),

                IconButton(
                  icon: const Icon(
                    Icons.swap_horiz,
                    size: 28,
                  ),
                  tooltip: 'Swap currencies',
                  onPressed: () {
                    setState(() {
                      final temp = _sourceCurrency;
                      _sourceCurrency = _destCurrency;
                      _destCurrency = temp;
                    });
                  },
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: _buildCurrencyDropdown(
                    label: 'To',
                    value: _destCurrency,
                    onChanged: (value) {
                      setState(() {
                        _destCurrency = value!;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            //convert button
            ElevatedButton.icon(
              onPressed: _convert,
              icon: const Icon(Icons.calculate_outlined),
              label: const Text(
                'Convert',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 28),

            if (_errorMessage != null)
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.red,
                  fontSize: 16,
                ),
              ),

            //conv result
            if (_convertedAmount != null)
              Card(
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const Text(
                        'Result',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        '${_amountController.text} '
                            '$_sourceCurrency = '
                            '${_convertedAmount!.toStringAsFixed(2)} '
                            '$_destCurrency',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const Spacer(),

            const Text(
              'Alexandra’s Currency Converter • 2026',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  //currency DropdownButton
  Widget _buildCurrencyDropdown({
    required String label,
    required String value,
    required ValueChanged<String?> onChanged,
  }) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: _currencies
              .map(
                (currency) => DropdownMenuItem(
              value: currency,
              child: Text(currency),
            ),
          )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}