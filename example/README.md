# Ejemplo de Uso - Duckito Widgets

Esta carpeta contiene una aplicación de ejemplo funcional que demuestra todos los widgets del paquete `flutter_package_duckito`.

## Cómo ejecutar el ejemplo

### Opción 1: Desde VS Code
1. Abre esta carpeta en VS Code
2. Ejecuta `flutter pub get`
3. Presiona F5 o selecciona "Run" → "Start Debugging"

### Opción 2: Desde terminal
```bash
cd example
flutter pub get
flutter run
```

## Qué verás en la app

La aplicación demuestra:

1. **CustomButton** - Tres botones con diferentes colores
2. **GradientCard** - Dos tarjetas con gradientes diferentes
3. **LoadingSpinner** - Un botón que simula una carga de 3 segundos
4. **AnimatedListItem** - Tres items que entran con animación

Prueba:
- Presiona los botones para ver los SnackBars
- Presiona "Simular Carga" para ver el spinner
- Toca los items de la lista
- Desplázate para ver todos los widgets

## Estructura del ejemplo

```
example/
├── lib/
│   └── main.dart           # Código de la aplicación
├── pubspec.yaml            # Configuración
└── README.md               # Este archivo
```

## Entender el código

Todos los widgets se importan con:
```dart
import 'package:flutter_package_duckito/flutter_package_duckito.dart';
```

Luego se usan en el `build()` method:
```dart
CustomButton(
  label: 'Mi Botón',
  onPressed: () {
    print('Presionado!');
  },
)
```

## Modifica el ejemplo

Puedes:
- Cambiar los colores
- Cambiar el texto de los botones
- Agregar más widgets
- Cambiar las animaciones
- Agregar más funcionalidad

¡Todo es tuyo para experimentar!

## ¿Problemas?

Si tienes errores:
1. Ejecuta `flutter clean`
2. Ejecuta `flutter pub get`
3. Reinicia VS Code
4. Intenta nuevamente

---

**¿Quieres crear tu propia app?** Copia este proyecto y modifícalo como quieras.
