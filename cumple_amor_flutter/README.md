# Cumple Amor - Aplicación de Cumpleaños Flutter 💖

Una hermosa aplicación de cumpleaños creada con Flutter para Android.

## 📋 Requisitos Previos

- Flutter SDK instalado (versión 3.0 o superior)
- Android Studio o VS Code con extensiones de Flutter
- Java JDK 11 o superior
- Un dispositivo Android o emulador

## 🚀 Instalación

### 1. Instalar Flutter

Si no tienes Flutter instalado, descárgalo desde: https://flutter.dev/docs/get-started/install

### 2. Verificar la instalación

```bash
flutter doctor
```

### 3. Instalar dependencias del proyecto

```bash
cd cumple_amor_flutter
flutter pub get
```

## 📁 Agregar tus archivos multimedia

Debes copiar los siguientes archivos a la carpeta `assets`:

### Imágenes (en `assets/images/`):
- `fondo_cumple.jpg` - Imagen de fondo
- `foto_de_dos.jpg` - Foto de ustedes dos
- `corazon_brillante.png` - Icono de corazón para la animación
- `corazon_pequeno.png` - Corazón pequeño que aparece al final
- `regalo.png` - Icono de regalo para el botón

### Audio (en `assets/audio/`):
- `cumple_cancion.wav` - Canción de cumpleaños

**Nota:** Si no tienes algunos archivos, la app funcionará igual mostrando iconos por defecto.

## 🔨 Compilar la aplicación

### Para ejecutar en modo desarrollo:

```bash
flutter run
```

### Para compilar un APK (Android):

```bash
flutter build apk --release
```

El APK se generará en: `build/app/outputs/flutter-apk/app-release.apk`

### Para compilar un APK optimizado por arquitectura:

```bash
flutter build apk --split-per-abi
```

Esto creará APKs separados para cada arquitectura (arm64-v8a, armeabi-v7a, x86_64), resultando en archivos más pequeños.

## 📱 Instalar en tu teléfono

1. Habilita "Orígenes desconocidos" en tu Android
2. Copia el archivo APK a tu teléfono
3. Abre el archivo APK desde el gestor de archivos
4. Instala la aplicación

O directamente desde la computadora:

```bash
flutter install
```

## ✨ Características

- ❤️ 25 corazones animados cayendo
- 🎵 Reproducción de música de cumpleaños
- 📳 Vibración al presionar el botón
- ✍️ Efecto de escritura del mensaje
- 💫 Animaciones suaves y profesionales
- 🎨 Diseño hermoso y romántico
- 📱 Optimizado para Android

## 🛠️ Solución de problemas

### Si la música no se reproduce:
Asegúrate de que el archivo `cumple_cancion.wav` esté en `assets/audio/` y que esté declarado en `pubspec.yaml`

### Si las imágenes no se muestran:
Verifica que las imágenes estén en `assets/images/` y declaradas en `pubspec.yaml`

### Si hay errores de compilación:
```bash
flutter clean
flutter pub get
flutter build apk --release
```

## 📝 Personalización

Para modificar el mensaje de cumpleaños, edita el archivo:
`lib/screens/cumple_screen.dart`

Busca la variable `_textoCompleto` y cambia el texto.

## 💝 Creado con amor

Aplicación desarrollada especialmente para mi catira hermosa. ¡Feliz cumpleaños! 🎂🎉

---

**Nota:** Esta aplicación fue convertida desde Kivy/Python a Flutter para mejor rendimiento y compilación nativa en Android.
