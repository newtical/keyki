import 'package:flutter/material.dart';

void main() {
  runApp(const CakeHavenApp());
}

class CakeHavenApp extends StatelessWidget {
  const CakeHavenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFE3F2FD),
        colorSchemeSeed: Colors.orange,
        fontFamily: 'Quicksand',
      ),
      home: const OrderFormPage(),
    );
  }
}

class OrderFormPage extends StatefulWidget {
  const OrderFormPage({super.key});

  @override
  State<OrderFormPage> createState() => _OrderFormPageState();
}

class _OrderFormPageState extends State<OrderFormPage> {
  final _recipientController = TextEditingController();
  final _addressController = TextEditingController();
  final _msgController = TextEditingController();
  final _instructionController = TextEditingController();

  String _selectedFlavor = 'Black Forest';
  String _selectedSize = '6" Mini (₱450)';
  String _selectedPayment = 'GCash';
  String _selectedDay = 'Monday';
  bool _addCandles = false;
  bool _addSparkler = false;
  bool _addGiftBox = false;

  final Map<String, List<String>> _flavorData = {
    'Black Forest': ['assets/bf.webp', 'Black Cake na Maraming Cherries na may kick ng alcohol pero di ka malalasing.'],
    'Biscoff Cheesecake': ['assets/bsc.jpg', 'Di tinipid sa biscoff, siguro 1 tub per cake.'],
    'Carrot Cake': ['assets/ck.webp', 'Para sa mga healthy person pero may sugar naman.'],
    'Red Velvet': ['assets/rv.webp', 'Classic cake lang na kulay red with white frosting.'],
    'Tiramisu Cake': ['assets/tk.jpg', 'Macoffee sha and masarap.'],
  };

  void _resetAll() {
    setState(() {
      _recipientController.clear();
      _addressController.clear();
      _msgController.clear();
      _instructionController.clear();
      _selectedFlavor = 'Black Forest';
      _selectedSize = '6" Mini (₱450)';
      _selectedPayment = 'GCash';
      _selectedDay = 'Monday';
      _addCandles = false;
      _addSparkler = false;
      _addGiftBox = false;
    });
  }

  void _showConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Order Confirmed! 🎂", 
          style: TextStyle(fontFamily: 'Pacifico', color: Colors.orange)),
        content: Text("Order received for ${_recipientController.text}!"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Done")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cake-o Pangilinan's Cake Shop", 
          style: TextStyle(fontFamily: 'Pacifico', fontSize: 24, color: Colors.white)),
        backgroundColor: Colors.orange[800],
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              width: MediaQuery.of(context).size.width * 0.7, 
              child: Column(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.orange, width: 5),
                        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          _flavorData[_selectedFlavor]![0],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _flavorData[_selectedFlavor]![1],
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(15, 0, 15, 20),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitle("1. Delivery Details"),
                  _buildInput(_recipientController, "Recipient Name", Icons.person_outline),
                  _buildInput(_addressController, "Delivery Address", Icons.location_on_outlined),
                  _buildInput(_msgController, "Dedication Message", Icons.favorite_border),
                  _buildInput(_instructionController, "Delivery Instructions", Icons.delivery_dining),

                  const Divider(height: 40),
                  _buildTitle("2. Cake Flavor"),
                  ..._flavorData.keys.map((f) => RadioListTile(
                    title: Text(f, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(_flavorData[f]![1]),
                    value: f,
                    groupValue: _selectedFlavor,
                    activeColor: Colors.orange,
                    onChanged: (v) => setState(() => _selectedFlavor = v!),
                  )),

                  const Divider(height: 40),
                  _buildTitle("3. Cake Size"),
                  _radio('6" Mini (₱450)', _selectedSize, (v) => setState(() => _selectedSize = v!)),
                  _radio('8" Regular (₱750)', _selectedSize, (v) => setState(() => _selectedSize = v!)),
                  _radio('10" Party (₱1200)', _selectedSize, (v) => setState(() => _selectedSize = v!)),

                  const Divider(height: 40),
                  _buildTitle("4. Add-ons"),
                  _check("Candles (+₱20)", _addCandles, (v) => setState(() => _addCandles = v!)),
                  _check("Sparkler (+₱50)", _addSparkler, (v) => setState(() => _addSparkler = v!)),
                  _check("Gift Box (+₱100)", _addGiftBox, (v) => setState(() => _addGiftBox = v!)),

                  const Divider(height: 40),
                  _buildTitle("5. Delivery Day"),
                  DropdownButtonFormField(
                    value: _selectedDay,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.orange[50],
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    items: ['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday']
                      .map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
                    onChanged: (v) => setState(() => _selectedDay = v!),
                  ),

                  const Divider(height: 40),
                  _buildTitle("6. Mode of Payment"),
                  _radio('GCash', _selectedPayment, (v) => setState(() => _selectedPayment = v!)),
                  _radio('Card', _selectedPayment, (v) => setState(() => _selectedPayment = v!)),
                  _radio('Cash on Delivery', _selectedPayment, (v) => setState(() => _selectedPayment = v!)),

                  const SizedBox(height: 40),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _resetAll,
                          style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(18)),
                          child: const Text("RESET"),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _showConfirmation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[800],
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(18),
                          ),
                          child: const Text("SUBMIT"),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: Text(t, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange)),
  );

  Widget _buildInput(TextEditingController c, String l, IconData i) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: TextField(
      controller: c,
      decoration: InputDecoration(
        labelText: l,
        prefixIcon: Icon(i, color: Colors.orange),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );

  Widget _radio(String v, String g, Function(String?) onC) => RadioListTile(
    title: Text(v), value: v, groupValue: g, onChanged: onC, dense: true,
  );

  Widget _check(String l, bool v, Function(bool?) onC) => CheckboxListTile(
    title: Text(l), value: v, onChanged: onC, dense: true, controlAffinity: ListTileControlAffinity.leading,
  );
}