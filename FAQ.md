# Preguntas Frecuentes (FAQ) - Duckito Widgets

## Instalación y Setup

### P: ¿Cómo instalo el paquete?
**R:** Añade esta línea a tu `pubspec.yaml` bajo `dependencies`:
```yaml
flutter_package_duckito:
  git:
    url: https://github.com/tuusuario/flutter_package_duckito.git
    ref: main
```
Luego ejecuta `flutter pub get`.

### P: ¿Puedo usar el paquete con mi versión de Flutter?
**R:** Sí, el paquete es compatible con Flutter 1.17.0 o superior. Verifica tu versión con `flutter --version`.

### P: ¿Qué hago si tengo problemas de "package not found"?
**R:** 
1. Ejecuta `flutter clean`
2. Ejecuta `flutter pub get`
3. Verifica que la URL en `pubspec.yaml` sea correcta
4. Asegúrate de tener conexión a internet

## Uso de los Widgets

### P: ¿Puedo personalizar los widgets?
**R:** Sí, todos los widgets tienen parámetros personalizables. Revisa la documentación en README.md o GUIA_ALUMNOS.md.

### P: ¿Cómo cambio los colores de GradientCard?
**R:** Usa el parámetro `colors`:
```dart
GradientCard(
  colors: [Colors.red, Colors.orange],
  child: YourWidget(),
)
```

### P: ¿Puedo agregar mi propio estilo a CustomButton?
**R:** Sí, personaliza con estos parámetros:
- `backgroundColor` - Color de fondo
- `textColor` - Color del texto
- `borderRadius` - Radio de esquinas
- `padding` - Relleno interno

### P: ¿Cómo hago que la animación sea más rápida o lenta?
**R:** Usa el parámetro `duration`:
```dart
AnimatedListItem(
  duration: const Duration(milliseconds: 300),
  child: YourWidget(),
)
```

## Problemas Comunes

### P: Mi CustomButton no responde al toque
**R:** Asegúrate de tener un `onPressed` definido:
```dart
CustomButton(
  label: 'Click',
  onPressed: () {
    print('¡Presionado!');
  },
)
```

### P: El LoadingSpinner no gira
**R:** Verifica que lo estés usando dentro de un widget que se construya correctamente. Si usas `setState`, colócalo en un `Column` o `Center`.

### P: Los AnimatedListItem se animan muy rápido
**R:** Aumenta la duración:
```dart
AnimatedListItem(
  duration: const Duration(seconds: 1),
  child: YourWidget(),
)
```

### P: Los colores del gradiente se ven raros
**R:** GradientCard crea un gradiente lineal. Prueba con colores que combinen bien. Por ejemplo:
- Azul → Cian → Teal ✅
- Rojo → Naranja → Amarillo ✅
- Morado → Rosa → Rojo ✅

## Errores Específicos

### P: "LateInitializationError: Field '_animationController' not initialized"
**R:** Esto ocurre si el widget se destruye antes de completarse. Añade este check en `dispose()`:
```dart
if (mounted) {
  setState(() {
    // tu código
  });
}
```

### P: "Null check operator used on a null value"
**R:** Asegúrate de que todos los parámetros requeridos estén definidos. Por ejemplo, `CustomButton` requiere `label` y `onPressed`.

### P: El widget no se importa correctamente
**R:** Verifica que escribiste correctamente:
```dart
import 'package:flutter_package_duckito/flutter_package_duckito.dart';
```

## Mejores Prácticas

### P: ¿Cómo estructuro mi código usando estos widgets?
**R:** Sigue este patrón:
```dart
// 1. Importa el paquete
import 'package:flutter_package_duckito/flutter_package_duckito.dart';

// 2. Usa el widget
Widget build(BuildContext context) {
  return GradientCard(
    child: CustomButton(
      label: 'Tap me',
      onPressed: _handleTap,
    ),
  );
}

// 3. Implementa tu lógica
void _handleTap() {
  // Tu código aquí
}
```

### P: ¿Puedo combinar múltiples widgets?
**R:** ¡Absolutamente! Ejemplo:
```dart
GradientCard(
  colors: [Colors.blue, Colors.purple],
  child: Column(
    children: [
      const Text('Título'),
      const SizedBox(height: 16),
      CustomButton(
        label: 'Aceptar',
        onPressed: () {},
      ),
    ],
  ),
)
```

### P: ¿Cómo creo una lista de items animados?
**R:** Usa `ListView.builder` con `AnimatedListItem`:
```dart
ListView.builder(
  itemCount: myList.length,
  itemBuilder: (context, index) {
    return AnimatedListItem(
      duration: Duration(milliseconds: 300 + (index * 100)),
      child: ListTile(
        title: Text(myList[index]),
      ),
    );
  },
)
```

## Contribución y Feedback

### P: ¿Cómo reporto un bug?
**R:** Abre un issue en GitHub con:
- Descripción del problema
- Código que lo reproduce
- Versión de Flutter
- Código de error (si hay)

### P: ¿Puedo sugerir nuevos widgets?
**R:** Sí, abre un issue en GitHub con tu idea. Describe:
- Qué hace el widget
- Caso de uso
- Ejemplo de código deseado

### P: ¿Puedo contribuir con mi propio widget?
**R:** ¡Claro! Haz un fork, agrega tu widget siguiendo la estructura, y abre un pull request.

## Optimización y Rendimiento

### P: ¿Los widgets afectan el rendimiento?
**R:** No significativamente. Los widgets usan animaciones eficientes, pero si tienes muchos `AnimatedListItem` en pantalla simultáneamente, considera usar `ListView.builder`.

### P: ¿Puedo usar estos widgets en Web?
**R:** Sí, Flutter soporta web y estos widgets funcionan correctamente.

### P: ¿Funcionan en iOS, Android, Web, Desktop?
**R:** Sí, estos widgets son multiplataforma y funcionan en todas las plataformas soportadas por Flutter.

## Ayuda Adicional

### P: ¿Dónde puedo encontrar más ejemplos?
**R:** 
- `example_app.dart` - Aplicación completa con todos los widgets
- `GUIA_ALUMNOS.md` - Guía con ejercicios prácticos
- `README.md` - Documentación oficial

### P: ¿Hay un canal de Discord o comunidad?
**R:** Contacta a tu profesor para unirte al grupo de clase.

### P: ¿Cómo aprendo más sobre Flutter?
**R:** Visita:
- https://flutter.dev - Documentación oficial
- https://pub.dev - Repositorio de paquetes
- https://dart.dev - Lenguaje Dart

---

**¿Tu pregunta no aparece aquí?** Contacta a tu profesor o abre un issue en GitHub.

¡Feliz codificación! 🦆💻
