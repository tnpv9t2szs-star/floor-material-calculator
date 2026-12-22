import 'package:material_ui/material_ui.dart';

import 'material_calculator.dart';
import 'materials.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lattiapinnoitteen materiaalimenekki',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _formKey = GlobalKey<FormState>();
  final _areaController = TextEditingController();
  final _thicknessController = TextEditingController();
  final _densityController = TextEditingController();
  String? _selectedMaterial;
  double? _resultKg;

  @override
  void dispose() {
    _areaController.dispose();
    _thicknessController.dispose();
    _densityController.dispose();
    super.dispose();
  }

  void _onMaterialChanged(String? value) {
    if (value == null) {
      return;
    }
    final material = floorMaterials.firstWhere(
      (material) => material.name == value,
    );
    setState(() {
      _selectedMaterial = value;
      _densityController.text = material.specificWeightGramsPerCubicCentimeter
          .toString()
          .replaceAll('.', ',');
      _resultKg = null;
    });
  }

  void _calculate() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final result = calculateMaterialRequirementKg(
      areaSquareMeters: parseDecimal(_areaController.text),
      thicknessMillimeters: parseDecimal(_thicknessController.text),
      specificWeightGramsPerCubicCentimeter: parseDecimal(
        _densityController.text,
      ),
    );
    setState(() {
      _resultKg = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lattiapinnoitteen materiaalimenekki')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Laske materiaalitarve',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Pinta-ala (m²) × paksuus (mm) × ominaispaino (g/cm³)',
                  ),
                  const SizedBox(height: 24),
                  DropdownButtonFormField<String>(
                    key: const Key('material-dropdown'),
                    initialValue: _selectedMaterial,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Materiaali',
                      border: OutlineInputBorder(),
                    ),
                    hint: const Text('Valitse materiaali'),
                    items: floorMaterials
                        .map(
                          (material) => DropdownMenuItem<String>(
                            value: material.name,
                            child: Text(material.name),
                          ),
                        )
                        .toList(),
                    onChanged: _onMaterialChanged,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const Key('area-field'),
                    controller: _areaController,
                    decoration: const InputDecoration(
                      labelText: 'Pinta-ala (m²)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: _validatePositiveDecimal,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const Key('thickness-field'),
                    controller: _thicknessController,
                    decoration: const InputDecoration(
                      labelText: 'Paksuus (mm)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: _validatePositiveDecimal,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const Key('density-field'),
                    controller: _densityController,
                    decoration: const InputDecoration(
                      labelText: 'Ominaispaino (g/cm³)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: _validatePositiveDecimal,
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _calculate,
                    child: const Text('Laske'),
                  ),
                  if (_resultKg != null) ...[
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            if (_selectedMaterial != null)
                              Text(
                                _selectedMaterial!,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            const SizedBox(height: 8),
                            Text(
                              'Materiaalitarve: ${formatKilograms(_resultKg!)} kg',
                              style: Theme.of(context).textTheme.headlineSmall,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String? _validatePositiveDecimal(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Syötä luku';
  }
  final parsed = double.tryParse(value.trim().replaceAll(',', '.'));
  if (parsed == null || !parsed.isFinite) {
    return 'Virheellinen luku';
  }
  if (parsed <= 0) {
    return 'Luvun on oltava suurempi kuin nolla';
  }
  return null;
}
