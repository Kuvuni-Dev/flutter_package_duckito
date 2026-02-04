import 'package:flutter/material.dart';
import 'package:flutter_package_duckito/flutter_package_duckito.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Duckito Widgets Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const DuckitoDemoPage(),
    );
  }
}

class DuckitoDemoPage extends StatefulWidget {
  const DuckitoDemoPage({Key? key}) : super(key: key);

  @override
  State<DuckitoDemoPage> createState() => _DuckitoDemoPageState();
}

class _DuckitoDemoPageState extends State<DuckitoDemoPage> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🦆 Duckito Widgets Demo'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ======================================================================
              // FEEDBACK WIDGETS - Widgets de interacción con usuario
              // ======================================================================

              // Demostración de DuckButton (antes CustomButton)
              _buildSectionTitle('🔘 DuckButton (Feedback Widgets)'),
              _buildSubtitle('Botón con animación de escala'),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Usando el nuevo nombre: DuckButton
                  DuckButton(
                    label: 'Azul',
                    onPressed: () {
                      _showSnackBar('¡Botón azul presionado!');
                    },
                    backgroundColor: Colors.blue,
                  ),
                  DuckButton(
                    label: 'Verde',
                    onPressed: () {
                      _showSnackBar('¡Botón verde presionado!');
                    },
                    backgroundColor: Colors.green,
                  ),
                  DuckButton(
                    label: 'Rosa',
                    onPressed: () {
                      _showSnackBar('¡Botón rosa presionado!');
                    },
                    backgroundColor: Colors.pink,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildNote(
                'Nota: CustomButton sigue siendo un alias de DuckButton para compatibilidad.',
              ),
              const SizedBox(height: 32),

              // ======================================================================
              // DISPLAY WIDGETS - Widgets para mostrar contenido
              // ======================================================================

              // Demostración de GradientCard
              _buildSectionTitle('🎨 GradientCard (Display Widgets)'),
              _buildSubtitle('Tarjeta con gradiente personalizable'),
              const SizedBox(height: 12),
              GradientCard(
                colors: [Colors.purple, Colors.pink],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Tarjeta con Gradiente',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Este widget muestra un gradiente hermoso con sombra.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GradientCard(
                colors: [Colors.orange, Colors.red],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                child: const Text(
                  'Puedes personalizar los colores y la dirección del gradiente',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // ======================================================================
              // FEEDBACK WIDGETS - LoadingSpinner
              // ======================================================================

              // Demostración de LoadingSpinner
              _buildSectionTitle('⏳ LoadingSpinner (Feedback Widgets)'),
              _buildSubtitle('Indicador de carga con animación'),
              const SizedBox(height: 12),
              if (_isLoading)
                Center(
                  child: Column(
                    children: const [
                      LoadingSpinner(
                        color: Colors.blue,
                        size: 60,
                      ),
                      SizedBox(height: 16),
                      Text('Cargando...'),
                    ],
                  ),
                )
              else
                DuckButton(
                  label: 'Simular Carga',
                  onPressed: _simulateLoading,
                  backgroundColor: Colors.blue,
                ),
              const SizedBox(height: 32),

              // ======================================================================
              // ANIMATION WIDGETS - AnimatedListItem
              // ======================================================================

              // Demostración de AnimatedListItem
              _buildSectionTitle('✨ AnimatedListItem (Animation Widgets)'),
              _buildSubtitle('Items de lista con animación de entrada'),
              const SizedBox(height: 12),
              AnimatedListItem(
                child: ListTile(
                  tileColor: Colors.blue.shade50,
                  leading: const Icon(Icons.star, color: Colors.orange),
                  title: const Text('Elemento Animado 1'),
                  subtitle: const Text('Entra desde la izquierda'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () => _showSnackBar('Item 1 presionado'),
                ),
              ),
              const SizedBox(height: 8),
              AnimatedListItem(
                duration: const Duration(milliseconds: 600),
                child: ListTile(
                  tileColor: Colors.green.shade50,
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: const Text('Elemento Animado 2'),
                  subtitle: const Text('Duración personalizada'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () => _showSnackBar('Item 2 presionado'),
                ),
              ),
              const SizedBox(height: 8),
              AnimatedListItem(
                curve: Curves.bounceOut,
                child: ListTile(
                  tileColor: Colors.purple.shade50,
                  leading: const Icon(Icons.info, color: Colors.purple),
                  title: const Text('Elemento Animado 3'),
                  subtitle: const Text('Con curva bounceOut'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () => _showSnackBar('Item 3 presionado'),
                ),
              ),
              const SizedBox(height: 32),

              // ======================================================================
              // INFORMACIÓN DE LA ESTRUCTURA
              // ======================================================================

              _buildSectionTitle('🗂️ Estructura del Paquete'),
              _buildStructureInfo(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildSubtitle(String subtitle) {
    return Text(
      subtitle,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black54,
        fontStyle: FontStyle.italic,
      ),
    );
  }

  Widget _buildNote(String note) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Text(
        note,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.blue,
        ),
      ),
    );
  }

  Widget _buildStructureInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildNote(
          'El paquete Duckito está organizado en 13 categorías:\n\n'
          '✅ basic/ - Widgets fundamentales\n'
          '✅ displays/ - Mostrar contenido\n'
          '✅ feedback/ - Interacción con usuario\n'
          '✅ animations/ - Con animaciones\n'
          '✅ inputs/ - Entrada de datos\n'
          '✅ navigation/ - Navegación\n'
          '+ 7 categorías más (vacías, listas para expandir)\n\n'
          'Total: 4 widgets disponibles, capacidad para 50+',
        ),
      ],
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _simulateLoading() {
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        _showSnackBar('¡Carga completada!');
      }
    });
  }
}
