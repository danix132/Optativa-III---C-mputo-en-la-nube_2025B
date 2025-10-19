import 'package:flutter/material.dart';

class ImcPage extends StatefulWidget {
  const ImcPage({super.key});

  @override
  State<ImcPage> createState() => _ImcPageState();
}

class _ImcPageState extends State<ImcPage> {
  final _pesoCtrl = TextEditingController();
  final _estCtrl = TextEditingController();

  double? _imc;
  String? _clasificacion;
  String? _imgPath;

  @override
  void dispose() {
    _pesoCtrl.dispose();
    _estCtrl.dispose();
    super.dispose();
  }

  void _calcular() {
    final peso = double.tryParse(_pesoCtrl.text.replaceAll(',', '.'));
    final est = double.tryParse(_estCtrl.text.replaceAll(',', '.'));
    if (peso == null || est == null || est <= 0) {
      _mostrarSnack('Ingresa datos válidos');
      return;
    }

    final imc = peso / (est * est);
    final (clasif, img) = _clasificarSegunTabla(imc);

    setState(() {
      _imc = imc;
      _clasificacion = clasif;
      _imgPath = img;
    });
  }

  // Clasificación EXACTA (6 rangos) según tu tabla
  (String, String) _clasificarSegunTabla(double imc) {
    if (imc < 18) {
      return (
        'Peso Bajo. Necesario valorar signos de desnutrición',
        'assets/bajo.png',
      );
    } else if (imc < 25) {
      return ('Normal', 'assets/normal.png');
    } else if (imc < 27) {
      return ('Obesidad', 'assets/obesidad.png');
    } else if (imc < 30) {
      return (
        'Obesidad grado I. Riesgo relativo para enfermedades cardiovasculares',
        'assets/obesidad grado 1.png',
      );
    } else if (imc < 40) {
      return (
        'Obesidad grado II. Riesgo relativo muy alto para enfermedades cardiovasculares',
        'assets/obesidad grado 2.png',
      );
    } else {
      return (
        'Obesidad grado III (extrema o mórbida). Riesgo relativo extremadamente alto',
        'assets/obesidad grado 3.png',
      );
    }
  }

  void _limpiar() {
    setState(() {
      _pesoCtrl.clear();
      _estCtrl.clear();
      _imc = null;
      _clasificacion = null;
      _imgPath = null;
    });
  }

  void _mostrarSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora IMC'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Fórmula textual (simple)
            const Text(
              'IMC = Peso / Estatura²',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 14),

            TextField(
              controller: _pesoCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Peso (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _estCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Estatura (m)',
                hintText: 'Ej. 1.70',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: _calcular,
                    child: const Text('Calcular'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _limpiar,
                    child: const Text('Limpiar'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            if (_imc != null) ...[
              Center(
                child: Text(
                  'IMC: ${_imc!.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  _clasificacion ?? '',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (_imgPath != null)
                Center(
                  child: Image.asset(
                    _imgPath!,
                    height: 150,
                    errorBuilder: (_, __, ___) =>
                        const Text('No se pudo cargar la imagen'),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
