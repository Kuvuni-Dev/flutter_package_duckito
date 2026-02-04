# Guía para Alumnos: Usando Duckito Widgets

## Instalación

### Paso 1: Actualizar pubspec.yaml

En tu proyecto Flutter, abre `pubspec.yaml` y añade bajo `dependencies`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_package_duckito:
    git:
      url: https://github.com/tuusuario/flutter_package_duckito.git
      ref: main
```

Reemplaza `tuusuario` con el usuario GitHub del profesor.

### Paso 2: Obtener dependencias

En la terminal, ejecuta:

```bash
flutter pub get
```

## Usando los Widgets

### Importar los widgets

En tu archivo Dart:

```dart
import 'package:flutter_package_duckito/flutter_package_duckito.dart';
```

### Ejemplo básico

```dart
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
      home: Scaffold(
        appBar: AppBar(title: const Text('Mi App')),
        body: Center(
          child: CustomButton(
            label: 'Presiona',
            onPressed: () {
              print('¡Presionado!');
            },
          ),
        ),
      ),
    );
  }
}
```

## Ejemplos por Widget

### 1. CustomButton - Botón Personalizado

**Para un botón simple:**
```dart
CustomButton(
  label: 'Click aquí',
  onPressed: () {
    print('Botón presionado');
  },
)
```

**Para personalizar colores:**
```dart
CustomButton(
  label: 'Guardar',
  onPressed: () {},
  backgroundColor: Colors.green,
  textColor: Colors.white,
  borderRadius: 20.0,
  padding: 20.0,
)
```

### 2. GradientCard - Tarjeta con Gradiente

**Tarjeta simple:**
```dart
GradientCard(
  child: Text(
    'Contenido',
    style: TextStyle(color: Colors.white),
  ),
)
```

**Con colores personalizados:**
```dart
GradientCard(
  colors: [Colors.blue, Colors.cyan, Colors.teal],
  borderRadius: 20.0,
  padding: const EdgeInsets.all(24),
  child: Column(
    children: [
      const Text('Título', style: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      )),
      const SizedBox(height: 12),
      const Text('Descripción', style: TextStyle(
        color: Colors.white70,
      )),
    ],
  ),
)
```

### 3. LoadingSpinner - Indicador de Carga

**Spinner simple:**
```dart
const LoadingSpinner()
```

**Personalizado:**
```dart
LoadingSpinner(
  color: Colors.purple,
  size: 80.0,
  duration: Duration(seconds: 1),
)
```

**En una pantalla:**
```dart
bool isLoading = true;

if (isLoading)
  const LoadingSpinner()
else
  const Text('¡Cargado!')
```

### 4. AnimatedListItem - Item de Lista Animado

**Item simple:**
```dart
AnimatedListItem(
  child: ListTile(
    title: const Text('Mi Item'),
  ),
)
```

**Con acciones:**
```dart
AnimatedListItem(
  onTap: () {
    print('Item presionado');
  },
  child: ListTile(
    leading: const Icon(Icons.star),
    title: const Text('Favorito'),
    trailing: const Icon(Icons.arrow_forward),
  ),
)
```

**En una lista:**
```dart
ListView(
  children: [
    AnimatedListItem(
      child: ListTile(title: const Text('Elemento 1')),
    ),
    AnimatedListItem(
      child: ListTile(title: const Text('Elemento 2')),
    ),
    AnimatedListItem(
      child: ListTile(title: const Text('Elemento 3')),
    ),
  ],
)
```

## Ejercicios Prácticos

### Ejercicio 1: Crear una tarjeta de usuario

```dart
GradientCard(
  colors: [Colors.indigo, Colors.purple],
  child: Column(
    children: [
      const CircleAvatar(
        radius: 40,
        backgroundColor: Colors.white,
        child: Icon(Icons.person, size: 50),
      ),
      const SizedBox(height: 16),
      const Text(
        'Juan Pérez',
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      const Text(
        'juan@example.com',
        style: TextStyle(color: Colors.white70),
      ),
      const SizedBox(height: 16),
      CustomButton(
        label: 'Ver Perfil',
        onPressed: () {},
        backgroundColor: Colors.white,
        textColor: Colors.indigo,
      ),
    ],
  ),
)
```

### Ejercicio 2: Pantalla de carga

```dart
class LoadingScreen extends StatefulWidget {
  const LoadingScreen({Key? key}) : super(key: key);

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      setState(() => _isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isLoading
            ? const LoadingSpinner(size: 100)
            : GradientCard(
                colors: [Colors.green, Colors.teal],
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle, 
                      color: Colors.white, size: 60),
                    const SizedBox(height: 16),
                    const Text(
                      '¡Cargado!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
```

### Ejercicio 3: Lista de tareas

```dart
ListView.builder(
  itemCount: 5,
  itemBuilder: (context, index) {
    return AnimatedListItem(
      duration: Duration(milliseconds: 300 + (index * 100)),
      child: ListTile(
        leading: Checkbox(
          value: false,
          onChanged: (value) {},
        ),
        title: Text('Tarea ${index + 1}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () {},
        ),
      ),
    );
  },
)
```

## Solución de Problemas

**Error: "flutter_package_duckito not found"**
- Asegúrate de ejecutar `flutter pub get`
- Verifica la URL en `pubspec.yaml`

**Los widgets no se ven**
- Verifica que tengas la última versión: `flutter pub upgrade`
- Recarga el proyecto: `flutter clean` y `flutter pub get`

**La animación es muy lenta/rápida**
- Usa el parámetro `duration` para ajustar

## Recursos

- [Documentación oficial de Flutter](https://flutter.dev)
- [Pub.dev](https://pub.dev) - Repositorio de paquetes
- [Documentación de widgets](https://api.flutter.dev)

---

¡Diviértete creando con Duckito! 🦆
