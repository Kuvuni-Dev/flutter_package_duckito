# Flutter Package Duckito

Un paquete Flutter educativo con ejemplos de widgets personalizados para aprender desarrollo en Flutter. Perfecto para alumnos que quieren aprender a crear componentes reutilizables.

## Características

- ✨ **CustomButton** - Un botón personalizado con animación de escala
- 🎨 **GradientCard** - Una tarjeta con gradientes y sombra
- ⏳ **LoadingSpinner** - Indicador de carga animado
- 📋 **AnimatedListItem** - Items de lista con animación de entrada

## Instalación

### Opción 1: Desde GitHub (Recomendado)

Añade a tu `pubspec.yaml`:

```yaml
dependencies:
  flutter_package_duckito:
    git:
      url: https://github.com/Kuvuni-Dev/flutter_package_duckito.git
      ref: main
```

Luego ejecuta:
```bash
flutter pub get
```

### Opción 2: Dependencia local

Si clonaste el repositorio localmente:

```yaml
dependencies:
  flutter_package_duckito:
    path: ../flutter_package_duckito
```

## Uso

### CustomButton

Un botón personalizado con animación de escala y estilos modernos:

```dart
import 'package:flutter_package_duckito/flutter_package_duckito.dart';

CustomButton(
  label: 'Presiona aquí',
  onPressed: () {
    print('¡Botón presionado!');
  },
  backgroundColor: Colors.green,
  textColor: Colors.white,
  borderRadius: 12.0,
)
```

**Parámetros:**
- `label` (String, required) - Texto del botón
- `onPressed` (VoidCallback, required) - Función al presionar
- `backgroundColor` (Color) - Color de fondo (default: Colors.blue)
- `textColor` (Color) - Color del texto (default: Colors.white)
- `borderRadius` (double) - Radio de bordes (default: 8.0)
- `padding` (double) - Relleno interno (default: 16.0)

### GradientCard

Una tarjeta con gradiente de colores:

```dart
GradientCard(
  colors: [Colors.purple, Colors.pink],
  child: Column(
    children: [
      Text('Contenido', style: TextStyle(color: Colors.white)),
    ],
  ),
)
```

**Parámetros:**
- `child` (Widget, required) - Contenido dentro de la tarjeta
- `colors` (List<Color>) - Colores del gradiente
- `borderRadius` (double) - Radio de bordes (default: 12.0)
- `padding` (EdgeInsets) - Relleno interno (default: all 16.0)
- `margin` (EdgeInsets) - Margen externo (default: all 8.0)
- `begin` y `end` (AlignmentGeometry) - Dirección del gradiente

### LoadingSpinner

Un indicador de carga con animación:

```dart
LoadingSpinner(
  color: Colors.blue,
  size: 60.0,
)
```

**Parámetros:**
- `color` (Color) - Color del spinner (default: Colors.blue)
- `size` (double) - Tamaño en píxeles (default: 50.0)
- `duration` (Duration) - Duración de la rotación (default: 2 segundos)

### AnimatedListItem

Un item de lista con animación de entrada:

```dart
AnimatedListItem(
  child: ListTile(
    title: Text('Elemento de lista'),
  ),
  onTap: () {
    print('Item presionado');
  },
)
```

**Parámetros:**
- `child` (Widget, required) - Contenido del item
- `duration` (Duration) - Duración de la animación (default: 500ms)
- `curve` (Curve) - Curva de animación (default: Curves.easeOut)
- `onTap` (VoidCallback) - Función al tocar el item

## Ejemplo Completo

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
        appBar: AppBar(title: const Text('Duckito Widgets')),
        body: ListView(
          children: [
            GradientCard(
              colors: [Colors.blue, Colors.cyan],
              child: Column(
                children: [
                  const Text(
                    'Bienvenido a Duckito',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    label: 'Toca aquí',
                    onPressed: () {},
                    backgroundColor: Colors.white,
                    textColor: Colors.blue,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AnimatedListItem(
              child: ListTile(
                title: const Text('Item animado 1'),
                trailing: const Icon(Icons.arrow_forward),
              ),
            ),
            AnimatedListItem(
              child: ListTile(
                title: const Text('Item animado 2'),
                trailing: const Icon(Icons.arrow_forward),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Estructura del Proyecto

```
lib/
├── flutter_package_duckito.dart    # Archivo principal (exporta todo)
└── src/
    ├── custom_button.dart          # Widget CustomButton
    ├── gradient_card.dart          # Widget GradientCard
    ├── loading_spinner.dart        # Widget LoadingSpinner
    └── animated_list_item.dart     # Widget AnimatedListItem
```

## Contribuciones

¡Las contribuciones son bienvenidas! Si quieres añadir nuevos widgets:

1. Crea una rama: `git checkout -b feature/nuevo-widget`
2. Realiza tus cambios
3. Envía un pull request

## Licencia

Este proyecto está bajo la licencia MIT. Ver el archivo [LICENSE](LICENSE) para más detalles.

## Autor

Creado como material educativo para el Curso de Flutter por Julián González.

---

**¿Necesitas ayuda?** Abre un issue en el repositorio o consulta la documentación de Flutter en https://flutter.dev
