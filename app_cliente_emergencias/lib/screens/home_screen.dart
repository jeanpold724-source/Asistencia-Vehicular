import 'package:flutter/material.dart';
import 'vehicle_screen.dart';
import 'request_screen.dart';
import 'my_requests_screen.dart';

class HomeScreen extends StatelessWidget {
  final Map<String, dynamic> usuario;

  const HomeScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Color(0xFF1E4E8C)),
              ),
              accountName: Text(usuario['nombre'] ?? 'Usuario'),
              accountEmail: Text(usuario['email'] ?? ''),
              decoration: const BoxDecoration(color: Color(0xFF1E4E8C)),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Inicio'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.directions_car_outlined),
              title: const Text('Registrar vehículo'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VehicleScreen(usuario: usuario),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.warning_amber_rounded),
              title: const Text('Registrar solicitud'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RequestScreen(usuario: usuario),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.list_alt_outlined),
              title: const Text('Mis solicitudes'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MyRequestsScreen(usuario: usuario),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Perfil'),
              onTap: () {
                Navigator.pop(context);
                _mostrarMensaje(context, 'Pantalla de perfil próximamente');
              },
            ),
            const Spacer(),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Cerrar sesión',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
      appBar: AppBar(
        title: const Text('Inicio'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF4F7FB), Color(0xFFE8EFF8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _headerBienvenida(),
                    const SizedBox(height: 24),
                    _infoUsuarioCard(),
                    const SizedBox(height: 28),
                    const Text(
                      'Accesos rápidos',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isSmall = constraints.maxWidth < 700;

                        if (isSmall) {
                          return Column(
                            children: [
                              _buildActionCard(
                                context,
                                icon: Icons.directions_car_outlined,
                                title: 'Registrar vehículo',
                                subtitle:
                                    'Agrega un vehículo nuevo a tu cuenta.',
                                color: const Color(0xFF1E4E8C),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          VehicleScreen(usuario: usuario),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              _buildActionCard(
                                context,
                                icon: Icons.warning_amber_rounded,
                                title: 'Registrar solicitud',
                                subtitle: 'Reporta una emergencia vehicular.',
                                color: const Color(0xFF1565C0),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          RequestScreen(usuario: usuario),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              _buildActionCard(
                                context,
                                icon: Icons.list_alt_outlined,
                                title: 'Mis solicitudes',
                                subtitle:
                                    'Consulta el estado de tus incidentes.',
                                color: const Color(0xFF00897B),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          MyRequestsScreen(usuario: usuario),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 16),
                              _buildActionCard(
                                context,
                                icon: Icons.person_outline,
                                title: 'Perfil',
                                subtitle: 'Revisa tu información personal.',
                                color: const Color(0xFF6A1B9A),
                                onTap: () {
                                  _mostrarMensaje(
                                    context,
                                    'Pantalla de perfil próximamente',
                                  );
                                },
                              ),
                            ],
                          );
                        }

                        return GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 18,
                          childAspectRatio: 1.6,
                          children: [
                            _buildActionCard(
                              context,
                              icon: Icons.directions_car_outlined,
                              title: 'Registrar vehículo',
                              subtitle: 'Agrega un vehículo nuevo a tu cuenta.',
                              color: const Color(0xFF1E4E8C),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        VehicleScreen(usuario: usuario),
                                  ),
                                );
                              },
                            ),
                            _buildActionCard(
                              context,
                              icon: Icons.warning_amber_rounded,
                              title: 'Registrar solicitud',
                              subtitle: 'Reporta una emergencia vehicular.',
                              color: const Color(0xFF1565C0),
                              onTap: () {
                                _mostrarMensaje(
                                  context,
                                  'Pantalla de registrar solicitud próximamente',
                                );
                              },
                            ),
                            _buildActionCard(
                              context,
                              icon: Icons.list_alt_outlined,
                              title: 'Mis solicitudes',
                              subtitle: 'Consulta el estado de tus incidentes.',
                              color: const Color(0xFF00897B),
                              onTap: () {
                                _mostrarMensaje(
                                  context,
                                  'Pantalla de mis solicitudes próximamente',
                                );
                              },
                            ),
                            _buildActionCard(
                              context,
                              icon: Icons.person_outline,
                              title: 'Perfil',
                              subtitle: 'Revisa tu información personal.',
                              color: const Color(0xFF6A1B9A),
                              onTap: () {
                                _mostrarMensaje(
                                  context,
                                  'Pantalla de perfil próximamente',
                                );
                              },
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Resumen rápido',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isSmall = constraints.maxWidth < 700;

                        if (isSmall) {
                          return Column(
                            children: const [
                              _StatCard(
                                title: 'Cuenta activa',
                                value: 'Sí',
                                icon: Icons.verified_user_outlined,
                              ),
                              SizedBox(height: 16),
                              _StatCard(
                                title: 'Rol',
                                value: 'Cliente',
                                icon: Icons.badge_outlined,
                              ),
                            ],
                          );
                        }

                        return const Row(
                          children: [
                            Expanded(
                              child: _StatCard(
                                title: 'Cuenta activa',
                                value: 'Sí',
                                icon: Icons.verified_user_outlined,
                              ),
                            ),
                            SizedBox(width: 16),
                            Expanded(
                              child: _StatCard(
                                title: 'Rol',
                                value: 'Cliente',
                                icon: Icons.badge_outlined,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerBienvenida() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF1E4E8C), Color(0xFF1565C0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.car_repair, color: Colors.white, size: 36),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bienvenido, ${usuario['nombre'] ?? 'Usuario'}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Gestiona tus emergencias vehiculares de forma rápida y organizada.',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoUsuarioCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Información del usuario',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            Wrap(
              runSpacing: 10,
              spacing: 20,
              children: [
                _infoItem('ID', '${usuario['id']}'),
                _infoItem('Nombre', '${usuario['nombre']}'),
                _infoItem('Correo', '${usuario['email']}'),
                _infoItem('Rol', '${usuario['id_rol']}'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem(String titulo, String valor) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            valor,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.black54, fontSize: 14),
              ),
              const Spacer(),
              const SizedBox(height: 18),
              Row(
                children: const [
                  Text(
                    'Abrir',
                    style: TextStyle(
                      color: Color(0xFF1E4E8C),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: Color(0xFF1E4E8C),
                    size: 18,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _mostrarMensaje(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFF1E4E8C).withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.insights_outlined,
                color: Color(0xFF1E4E8C),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Icon(icon, color: const Color(0xFF1E4E8C)),
          ],
        ),
      ),
    );
  }
}
