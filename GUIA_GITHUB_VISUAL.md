# 🚀 Guía Visual: Publicar tu Paquete en GitHub

## Paso 1: Crear un repositorio en GitHub

### 1.1 Accede a GitHub
1. Ve a https://github.com
2. Inicia sesión con tu cuenta (o crea una si no tienes)
3. Haz clic en el icono **➕ New** en la esquina superior derecha

```
┌─────────────────────────────────────┐
│ Your profile                        │
│ Your repositories                   │
│ Your projects                       │
│ ➕ New repository  ← AQUÍ           │
│ Import repository                   │
│ New gist                            │
└─────────────────────────────────────┘
```

### 1.2 Rellena los datos del repositorio

```
Repository name: flutter_package_duckito
Description: Un paquete Flutter educativo con widgets personalizados
Public ✓ (para que otros puedan verlo)

License: MIT

Crear repositorio
```

### 1.3 Copia el comando que GitHub te muestra

Después de crear el repositorio, verás algo como:

```bash
git remote add origin https://github.com/TU_USUARIO/flutter_package_duckito.git
git branch -M main
git push -u origin main
```

**Copia esta URL para el siguiente paso:**
```
https://github.com/TU_USUARIO/flutter_package_duckito.git
```

---

## Paso 2: Preparar tu proyecto local con Git

### 2.1 Abre PowerShell o Terminal

En Windows:
- Presiona `Win + X` → Selecciona "Terminal (Admin)"
- O usa VS Code → Terminal → New Terminal

### 2.2 Navega a tu proyecto

```powershell
cd "g:\Mi unidad\A_Cas_Training\CursoFlutterGetafe26\paquete_flutter\flutter_package_duckito"
```

### 2.3 Inicializa Git

```powershell
git init
```

Esto crea una carpeta `.git` invisible.

### 2.4 Agrega todos los archivos

```powershell
git add .
```

Verifica que se agregaron:
```powershell
git status
```

Deberías ver:
```
Changes to be committed:
  new file:   README.md
  new file:   pubspec.yaml
  ...
```

### 2.5 Haz el primer commit

```powershell
git commit -m "Initial commit: Duckito educational package with widgets"
```

---

## Paso 3: Conectar con GitHub

### 3.1 Configura tu nombre de usuario (primera vez)

```powershell
git config user.email "tu@email.com"
git config user.name "Tu Nombre"
```

### 3.2 Agrega el repositorio remoto

Reemplaza `TU_USUARIO` con tu usuario de GitHub:

```powershell
git remote add origin https://github.com/TU_USUARIO/flutter_package_duckito.git
```

### 3.3 Cambia a rama main

```powershell
git branch -M main
```

### 3.4 Sube tu código a GitHub

```powershell
git push -u origin main
```

Te pedirá que inicies sesión. Usa tus credenciales de GitHub.

**¡Listo!** Tu paquete está en GitHub 🎉

---

## Paso 4: Actualizar las URLs en tu código

Para que los enlaces en la documentación funcionen, actualiza estos archivos:

### 4.1 Abre `pubspec.yaml`

Busca estas líneas y reemplaza `tuusuario`:

```yaml
homepage: https://github.com/TU_USUARIO/flutter_package_duckito
repository: https://github.com/TU_USUARIO/flutter_package_duckito
bugtracker: https://github.com/TU_USUARIO/flutter_package_duckito/issues
```

### 4.2 Abre `README.md`

Busca esta línea y actualiza:

```yaml
git:
  url: https://github.com/TU_USUARIO/flutter_package_duckito.git
  ref: main
```

### 4.3 Abre `GITHUB_SETUP.md` (opcional)

Busca y reemplaza todas las instancias de `tuusuario` con tu usuario.

### 4.4 Sube los cambios

```powershell
git add .
git commit -m "Update GitHub URLs"
git push
```

---

## Paso 5: Verificar en GitHub

1. Ve a https://github.com/TU_USUARIO/flutter_package_duckito
2. Deberías ver:
   - ✅ Todos tus archivos
   - ✅ El README.md con la documentación
   - ✅ La rama `main`

Haz clic en algún archivo para verificar que se subió correctamente.

---

## Paso 6: Compartir con tus alumnos

### Opción A: Desde GitHub (Recomendado)

Dale a tus alumnos esta línea para agregar a `pubspec.yaml`:

```yaml
dependencies:
  flutter_package_duckito:
    git:
      url: https://github.com/TU_USUARIO/flutter_package_duckito.git
      ref: main
```

Ellos ejecutan:
```bash
flutter pub get
```

### Opción B: Copiar el enlace del repositorio

Comparte el enlace:
```
https://github.com/TU_USUARIO/flutter_package_duckito
```

Tus alumnos pueden hacer clic para explorar el código.

---

## Paso 7: (Avanzado) Crear una Release

Una release es una versión formal. Los alumnos pueden descargar el código en esa versión específica.

### 7.1 Actualiza la versión en `pubspec.yaml`

```yaml
version: 0.1.0
```

### 7.2 Crea un tag en Git

```powershell
git add pubspec.yaml
git commit -m "Bump version to 0.1.0"
git tag v0.1.0
git push
git push --tags
```

### 7.3 Crea la Release en GitHub

1. Ve a tu repositorio
2. Haz clic en "Releases" (en la derecha)
3. Haz clic en "Create a new release"
4. Selecciona el tag `v0.1.0`
5. Escribe un título y descripción
6. Publica

---

## 🎯 Comandos Git Útiles

```powershell
# Ver status
git status

# Ver commits
git log

# Ver cambios
git diff

# Deshacer último commit (sin perder cambios)
git reset HEAD~1

# Cambiar mensaje del último commit
git commit --amend -m "Nuevo mensaje"

# Ver ramas
git branch -a

# Crear nueva rama
git checkout -b feature/nuevo-widget
git push -u origin feature/nuevo-widget
```

---

## ✅ Checklist Final

- [ ] Creé el repositorio en GitHub
- [ ] Inicialicé Git en mi proyecto local
- [ ] Hice commit de mis archivos
- [ ] Conecté el repositorio remoto
- [ ] Hice push a GitHub
- [ ] Verifiqué que los archivos están en GitHub
- [ ] Actualicé las URLs en pubspec.yaml
- [ ] Actualicé las URLs en README.md
- [ ] Compartí el enlace con mis alumnos
- [ ] Mis alumnos pueden instalar el paquete

---

## 🆘 Solución de Problemas

### Error: "Authentication required"

Solución:
```powershell
git config --global user.email "tu@email.com"
git config --global user.name "Tu Nombre"
```

### Error: "Origin already exists"

Solución:
```powershell
git remote remove origin
git remote add origin https://github.com/TU_USUARIO/flutter_package_duckito.git
```

### No veo los cambios en GitHub

Asegúrate de:
1. Hacer `git add .`
2. Hacer `git commit -m "..."`
3. Hacer `git push`

En ese orden.

### El SSH no funciona

Usa HTTPS en lugar de SSH:
```powershell
git remote set-url origin https://github.com/TU_USUARIO/flutter_package_duckito.git
```

---

## 📚 Recursos Adicionales

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com)
- [Semantic Versioning](https://semver.org)

---

**¡Felicidades! Tu paquete está en GitHub y listo para compartir con tus alumnos.** 🎉🦆
