# Guía de Configuración para GitHub

## Pasos para subir tu paquete a GitHub

### 1. Crear un repositorio en GitHub

1. Ve a [github.com](https://github.com)
2. Inicia sesión en tu cuenta
3. Haz clic en el ícono `+` en la esquina superior derecha
4. Selecciona "New repository"
5. Nombra el repositorio: `flutter_package_duckito`
6. Añade una descripción: "Un paquete Flutter educativo con widgets personalizados"
7. Selecciona licencia: MIT
8. Haz clic en "Create repository"

### 2. Inicializar Git en tu proyecto local

```bash
cd flutter_package_duckito
git init
git add .
git commit -m "Initial commit: Duckito package with custom widgets"
```

### 3. Conectar con tu repositorio GitHub

```bash
git remote add origin https://github.com/tuusuario/flutter_package_duckito.git
git branch -M main
git push -u origin main
```

Reemplaza `tuusuario` con tu nombre de usuario de GitHub.

### 4. Actualizar el pubspec.yaml

```yaml
name: flutter_package_duckito
description: "Un paquete Flutter educativo con ejemplos de widgets personalizados"
version: 0.0.1
homepage: https://github.com/tuusuario/flutter_package_duckito
repository: https://github.com/tuusuario/flutter_package_duckito
bugtracker: https://github.com/tuusuario/flutter_package_duckito/issues
```

### 5. (Opcional) Publicar en pub.dev

Si quieres que se pueda instalar directamente desde pub.dev:

```bash
flutter pub publish
```

## Estructura recomendada para alumnos

Los alumnos pueden usar tu paquete de dos formas:

### Opción A: Por URL de GitHub

```yaml
dependencies:
  flutter_package_duckito:
    git:
      url: https://github.com/tuusuario/flutter_package_duckito.git
      ref: main
```

### Opción B: Por ruta local (durante desarrollo)

```yaml
dependencies:
  flutter_package_duckito:
    path: ../flutter_package_duckito
```

## Agregar nuevos widgets

Para mantener el proyecto educativo, sigue esta estructura:

1. Crea un nuevo archivo en `lib/src/mi_widget.dart`
2. Implementa tu widget
3. Exporta en `lib/flutter_package_duckito.dart`
4. Actualiza el `README.md` con ejemplos
5. Haz commit y push

Ejemplo:

```bash
git add .
git commit -m "feat: Add MyNewWidget"
git push
```

## Versionado

Usa [Semantic Versioning](https://semver.org/):
- `0.0.1` - Versión inicial
- `0.1.0` - Cuando agregues nuevos widgets
- `1.0.0` - Cuando sea considerado estable

Actualiza `pubspec.yaml` y crea un tag:

```bash
git tag v0.1.0
git push --tags
```

## Crear releases en GitHub

1. Ve a la pestaña "Releases" de tu repositorio
2. Haz clic en "Create a new release"
3. Selecciona el tag (ej: v0.1.0)
4. Escribe las notas de cambios
5. Publica

---

¡Listo! Ahora tus alumnos pueden usar tu paquete desde GitHub.
