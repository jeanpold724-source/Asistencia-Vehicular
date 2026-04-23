import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import '../services/api_service.dart';

class RequestScreen extends StatefulWidget {
  final Map<String, dynamic> usuario;

  const RequestScreen({super.key, required this.usuario});

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  final _formKey = GlobalKey<FormState>();

  final _descripcionController = TextEditingController();
  final _placaController = TextEditingController();

  double? _latitud;
  double? _longitud;

  int _idPrioridad = 2;
  int _idCategoria = 1;
  int _idEstado = 1;

  bool _loading = false;
  bool _analyzing = false;
  bool _gettingLocation = false;
  bool _isListening = false;

  String? _error;
  String? _iaResumen;
  String? _iaCategoria;
  String? _iaPrioridad;

  late stt.SpeechToText _speech;

  final Map<int, String> prioridades = {
    1: 'Crítica',
    2: 'Alta',
    3: 'Media',
    4: 'Baja',
  };

  final Map<int, String> categorias = {
    1: 'Mecánica general',
    2: 'Sistema eléctrico',
    3: 'Neumáticos y auxilio',
    4: 'Choque',
    5: 'Remolque y grúa',
  };

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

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

  Future<void> _escucharVoz() async {
    final micPermission = await Permission.microphone.request();

    if (!micPermission.isGranted) {
      setState(() {
        _error = 'Se requiere permiso de micrófono';
      });
      return;
    }

    final available = await _speech.initialize();

    if (!available) {
      setState(() {
        _error = 'No se pudo inicializar el reconocimiento de voz';
      });
      return;
    }

    setState(() {
      _isListening = true;
      _error = null;
    });

    await _speech.listen(
      onResult: (result) {
        setState(() {
          _descripcionController.text = result.recognizedWords;
        });
      },
    );
  }

  Future<void> _detenerEscucha() async {
    await _speech.stop();
    setState(() {
      _isListening = false;
    });
  }

  Future<void> _obtenerUbicacion() async {
    setState(() {
      _gettingLocation = true;
      _error = null;
    });

    try {
      final locationPermission = await Permission.location.request();

      if (!locationPermission.isGranted) {
        throw Exception('Permiso de ubicación denegado');
      }

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Activa la ubicación del dispositivo');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('No se concedió acceso a la ubicación');
      }

      final position = await Geolocator.getCurrentPosition();

      setState(() {
        _latitud = position.latitude;
        _longitud = position.longitude;
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ubicación obtenida correctamente')),
      );
    } catch (e) {
      setState(() {
        _error = 'No se pudo obtener la ubicación';
      });
    } finally {
      setState(() {
        _gettingLocation = false;
      });
    }
  }

  Future<void> _analizarConIA() async {
    if (_descripcionController.text.trim().isEmpty) {
      setState(() {
        _error = 'Primero ingresa o dicta una descripción';
      });
      return;
    }

    setState(() {
      _analyzing = true;
      _error = null;
    });

    try {
      final resultado = await ApiService.analizarTexto(
        descripcion: _descripcionController.text.trim(),
      );

      setState(() {
        _idCategoria = resultado['id_categoria'];
        _idPrioridad = resultado['id_prioridad'];
        _iaCategoria = resultado['categoria_sugerida'];
        _iaPrioridad = resultado['prioridad_sugerida'];
        _iaResumen = resultado['resumen'];
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Análisis realizado con IA')),
      );
    } catch (e) {
      setState(() {
        _error = 'No se pudo analizar el texto';
      });
    } finally {
      setState(() {
        _analyzing = false;
      });
    }
  }

  Future<void> _registrarSolicitud() async {
    if (!_formKey.currentState!.validate()) return;

    if (_latitud == null || _longitud == null) {
      setState(() {
        _error = 'Primero debes obtener tu ubicación';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      await ApiService.registrarSolicitud(
        fechaHora: DateTime.now().toIso8601String(),
        descripcion: _descripcionController.text.trim(),
        ubicacionLatitud: _latitud!,
        ubicacionLongitud: _longitud!,
        idPrioridad: _idPrioridad,
        idCategoria: _idCategoria,
        idEstado: _idEstado,
        idTecnico: null,
        idUsuario: widget.usuario['id'],
        placaVehiculo: _placaController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Solicitud registrada correctamente')),
      );

      _descripcionController.clear();
      _placaController.clear();

      setState(() {
        _latitud = null;
        _longitud = null;
        _iaResumen = null;
        _iaCategoria = null;
        _iaPrioridad = null;
        _idPrioridad = 2;
        _idCategoria = 1;
      });
    } catch (e) {
      setState(() {
        _error = 'No se pudo registrar la solicitud';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void dispose() {
    _descripcionController.dispose();
    _placaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar solicitud inteligente'),
      ),
      body: Container(
        width: double.infinity,
        color: const Color(0xFFF3F6FB),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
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
                          Icons.smart_toy_outlined,
                          size: 54,
                          color: Color(0xFF1E4E8C),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Nueva solicitud inteligente',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Describe tu problema, usa tu voz, analiza con IA y envía tu solicitud.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 24),

                        TextFormField(
                          controller: _descripcionController,
                          maxLines: 4,
                          decoration: _decoration(
                            'Descripción del problema',
                            Icons.description_outlined,
                          ).copyWith(
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isListening ? Icons.mic_off : Icons.mic,
                                color: _isListening ? Colors.red : Colors.blue,
                              ),
                              onPressed: () {
                                if (_isListening) {
                                  _detenerEscucha();
                                } else {
                                  _escucharVoz();
                                }
                              },
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Ingresa o dicta una descripción';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        TextFormField(
                          controller: _placaController,
                          decoration: _decoration(
                            'Placa del vehículo',
                            Icons.directions_car_outlined,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Ingresa la placa del vehículo';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: OutlinedButton.icon(
                            onPressed: _gettingLocation ? null : _obtenerUbicacion,
                            icon: const Icon(Icons.my_location),
                            label: Text(
                              _gettingLocation
                                  ? 'Obteniendo ubicación...'
                                  : 'Usar mi ubicación',
                            ),
                          ),
                        ),

                        if (_latitud != null && _longitud != null) ...[
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF4FF),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              'Ubicación detectada:\nLat: $_latitud\nLng: $_longitud',
                              style: const TextStyle(fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton.icon(
                            onPressed: _analyzing ? null : _analizarConIA,
                            icon: const Icon(Icons.psychology_alt_outlined),
                            label: Text(
                              _analyzing ? 'Analizando...' : 'Analizar con IA',
                            ),
                          ),
                        ),

                        if (_iaResumen != null) ...[
                          const SizedBox(height: 18),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F8FD),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Resultado de la IA',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text('Categoría sugerida: ${_iaCategoria ?? "-"}'),
                                Text('Prioridad sugerida: ${_iaPrioridad ?? "-"}'),
                                const SizedBox(height: 8),
                                Text('Resumen: ${_iaResumen ?? "-"}'),
                              ],
                            ),
                          ),
                        ],

                        const SizedBox(height: 18),

                        DropdownButtonFormField<int>(
                          value: _idPrioridad,
                          decoration: _decoration(
                            'Prioridad',
                            Icons.priority_high_outlined,
                          ),
                          items: prioridades.entries.map((entry) {
                            return DropdownMenuItem(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _idPrioridad = value!;
                            });
                          },
                        ),

                        const SizedBox(height: 16),

                        DropdownButtonFormField<int>(
                          value: _idCategoria,
                          decoration: _decoration(
                            'Categoría',
                            Icons.category_outlined,
                          ),
                          items: categorias.entries.map((entry) {
                            return DropdownMenuItem(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _idCategoria = value!;
                            });
                          },
                        ),

                        const SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: FilledButton.icon(
                            onPressed: _loading ? null : _registrarSolicitud,
                            icon: const Icon(Icons.send_outlined),
                            label: Text(
                              _loading ? 'Enviando...' : 'Enviar solicitud',
                            ),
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