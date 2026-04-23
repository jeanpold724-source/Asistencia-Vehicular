import 'package:flutter/material.dart';
import '../services/api_service.dart';

class VehicleScreen extends StatefulWidget {
  final Map<String, dynamic> usuario;

  const VehicleScreen({super.key, required this.usuario});

  @override
  State<VehicleScreen> createState() => _VehicleScreenState();
}

class _VehicleScreenState extends State<VehicleScreen> {
  final _formKey = GlobalKey<FormState>();

  final _placaController = TextEditingController();
  final _marcaController = TextEditingController();
  final _modeloController = TextEditingController();
  final _anioController = TextEditingController();
  final _kilometrajeController = TextEditingController();
  final _tipoCombustibleController = TextEditingController();
  final _colorController = TextEditingController();

  bool _loading = false;
  String? _error;

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }

  Future<void> _registrarVehiculo() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await ApiService.registrarVehiculo(
        placa: _placaController.text.trim(),
        marca: _marcaController.text.trim(),
        modelo: _modeloController.text.trim(),
        anio: _anioController.text.trim().isEmpty
            ? null
            : int.tryParse(_anioController.text.trim()),
        kilometraje: _kilometrajeController.text.trim().isEmpty
            ? null
            : int.tryParse(_kilometrajeController.text.trim()),
        tipoCombustible: _tipoCombustibleController.text.trim().isEmpty
            ? null
            : _tipoCombustibleController.text.trim(),
        color: _colorController.text.trim().isEmpty
            ? null
            : _colorController.text.trim(),
        idUsuario: widget.usuario['id'],
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vehículo registrado correctamente')),
      );

      _placaController.clear();
      _marcaController.clear();
      _modeloController.clear();
      _anioController.clear();
      _kilometrajeController.clear();
      _tipoCombustibleController.clear();
      _colorController.clear();
    } catch (e) {
      setState(() {
        _error = 'No se pudo registrar el vehículo';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    _placaController.dispose();
    _marcaController.dispose();
    _modeloController.dispose();
    _anioController.dispose();
    _kilometrajeController.dispose();
    _tipoCombustibleController.dispose();
    _colorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar vehículo'),
      ),
      body: Container(
        width: double.infinity,
        color: const Color(0xFFF3F6FB),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const Icon(
                          Icons.directions_car_outlined,
                          size: 54,
                          color: Color(0xFF1E4E8C),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Nuevo vehículo',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Completa los datos del vehículo para registrarlo en tu cuenta.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _placaController,
                          decoration: _decoration('Placa', Icons.badge_outlined),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Ingresa la placa';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _marcaController,
                          decoration: _decoration('Marca', Icons.build_outlined),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Ingresa la marca';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _modeloController,
                          decoration: _decoration('Modelo', Icons.car_rental_outlined),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Ingresa el modelo';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _anioController,
                          keyboardType: TextInputType.number,
                          decoration: _decoration('Año', Icons.calendar_today_outlined),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _kilometrajeController,
                          keyboardType: TextInputType.number,
                          decoration: _decoration('Kilometraje', Icons.speed_outlined),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _tipoCombustibleController,
                          decoration: _decoration('Tipo de combustible', Icons.local_gas_station_outlined),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _colorController,
                          decoration: _decoration('Color', Icons.palette_outlined),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton.icon(
                            onPressed: _loading ? null : _registrarVehiculo,
                            icon: const Icon(Icons.save_outlined),
                            label: _loading
                                ? const CircularProgressIndicator()
                                : const Text('Registrar vehículo'),
                          ),
                        ),
                        if (_error != null) ...[
                          const SizedBox(height: 16),
                          Text(
                            _error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}