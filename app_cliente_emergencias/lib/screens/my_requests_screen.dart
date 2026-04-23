import 'package:flutter/material.dart';
import '../services/api_service.dart';

class MyRequestsScreen extends StatefulWidget {
  final Map<String, dynamic> usuario;

  const MyRequestsScreen({super.key, required this.usuario});

  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen> {
  bool _loading = true;
  String? _error;
  List<dynamic> _solicitudes = [];

  @override
  void initState() {
    super.initState();
    _cargarSolicitudes();
  }

  Future<void> _cargarSolicitudes() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final data = await ApiService.obtenerSolicitudesPorUsuario(widget.usuario['id']);

      setState(() {
        _solicitudes = data;
      });
    } catch (e) {
      setState(() {
        _error = 'No se pudieron cargar las solicitudes';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  String _estadoTexto(int idEstado) {
    switch (idEstado) {
      case 1:
        return 'Pendiente';
      case 2:
        return 'En camino';
      case 3:
        return 'En proceso';
      case 4:
        return 'Finalizado';
      case 5:
        return 'Cancelado';
      default:
        return 'Desconocido';
    }
  }

  Color _estadoColor(int idEstado) {
    switch (idEstado) {
      case 1:
        return Colors.orange;
      case 2:
        return Colors.blue;
      case 3:
        return Colors.deepPurple;
      case 4:
        return Colors.green;
      case 5:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis solicitudes'),
      ),
      body: Container(
        width: double.infinity,
        color: const Color(0xFFF3F6FB),
        child: RefreshIndicator(
          onRefresh: _cargarSolicitudes,
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
                  ? Center(
                      child: Text(
                        _error!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    )
                  : _solicitudes.isEmpty
                      ? const Center(
                          child: Text('No tienes solicitudes registradas'),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: _solicitudes.length,
                          itemBuilder: (context, index) {
                            final solicitud = _solicitudes[index];
                            final estado = _estadoTexto(solicitud['id_estado']);
                            final colorEstado = _estadoColor(solicitud['id_estado']);

                            return Card(
                              elevation: 4,
                              margin: const EdgeInsets.only(bottom: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(16),
                                leading: CircleAvatar(
                                  backgroundColor: colorEstado.withOpacity(0.15),
                                  child: Icon(
                                    Icons.warning_amber_rounded,
                                    color: colorEstado,
                                  ),
                                ),
                                title: Text(
                                  'Solicitud #${solicitud['id']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        solicitud['descripcion'] ?? '',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colorEstado.withOpacity(0.12),
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          estado,
                                          style: TextStyle(
                                            color: colorEstado,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                trailing: const Icon(Icons.arrow_forward_ios_rounded),
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Pronto veremos el detalle de la solicitud #${solicitud['id']}',
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
        ),
      ),
    );
  }
}