import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000';

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/acceso/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('Credenciales incorrectas');
  }

  static Future<Map<String, dynamic>> registrarCliente({
    required String nombre,
    required String email,
    required String telefono,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/acceso/registrar-cliente'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'nombre': nombre,
        'email': email,
        'telefono': telefono,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('No se pudo registrar el cliente');
  }

  static Future<Map<String, dynamic>> registrarVehiculo({
    required String placa,
    required String marca,
    required String modelo,
    required int? anio,
    required int? kilometraje,
    required String? tipoCombustible,
    required String? color,
    required int idUsuario,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/acceso/registrar-vehiculo'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'placa': placa,
        'marca': marca,
        'modelo': modelo,
        'anio': anio,
        'kilometraje': kilometraje,
        'tipo_combustible': tipoCombustible,
        'color': color,
        'id_usuario': idUsuario,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('No se pudo registrar el vehículo');
  }

  static Future<List<dynamic>> obtenerSolicitudesPorUsuario(
    int idUsuario,
  ) async {
    final response = await http.get(
      Uri.parse('$baseUrl/servicio/solicitudes/usuario/$idUsuario'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    }

    throw Exception('No se pudieron obtener las solicitudes');
  }

  static Future<Map<String, dynamic>> registrarSolicitud({
    required String fechaHora,
    required String descripcion,
    required double ubicacionLatitud,
    required double ubicacionLongitud,
    required int idPrioridad,
    required int idCategoria,
    required int idEstado,
    int? idTecnico,
    required int idUsuario,
    required String placaVehiculo,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/servicio/registrar-solicitud'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'fecha_hora': fechaHora,
        'descripcion': descripcion,
        'ubicacion_latitud': ubicacionLatitud,
        'ubicacion_longitud': ubicacionLongitud,
        'id_prioridad': idPrioridad,
        'id_categoria': idCategoria,
        'id_estado': idEstado,
        'id_tecnico': idTecnico,
        'id_usuario': idUsuario,
        'placa_vehiculo': placaVehiculo,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('No se pudo registrar la solicitud');
  }

  static Future<Map<String, dynamic>> analizarTexto({
    required String descripcion,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/ia/analizar-texto'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'descripcion': descripcion}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }

    throw Exception('No se pudo analizar el texto');
  }
}
