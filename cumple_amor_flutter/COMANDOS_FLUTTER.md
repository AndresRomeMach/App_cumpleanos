# ⚡ COMANDOS RÁPIDOS PARA FLUTTER

## 📦 Instalación y Configuración

```powershell
# Verificar instalación de Flutter
flutter doctor

# Ver versión de Flutter
flutter --version

# Actualizar Flutter
flutter upgrade

# Limpiar caché
flutter clean
```

## 🔧 Gestión de Dependencias

```powershell
# Instalar dependencias del proyecto
flutter pub get

# Actualizar dependencias
flutter pub upgrade

# Ver dependencias desactua
flutter pub outdated
```

## 🏃 Ejecutar Aplicación

```powershell
# Modo desarrollo (con hot reload)
flutter run

# Modo release (optimizado)
flutter run --release

# Ver dispositivos conectados
flutter devices

# Ejecutar en dispositivo específico
flutter run -d <device_id>
```

## 📱 Compilar APK

```powershell
# APK universal (funciona en todos los dispositivos)
flutter build apk --release

# APKs separados por arquitectura (más pequeños)
flutter build apk --split-per-abi

# APK modo debug (para pruebas)
flutter build apk --debug

# Ver tamaño del APK
flutter build apk --analyze-size
```

## 🔍 Análisis y Debugging

```powershell
# Analizar código
flutter analyze

# Ver logs en tiempo real
flutter logs

# Modo verbose (más información)
flutter run -v

# Ejecutar tests
flutter test
```

## 🧹 Limpieza

```powershell
# Limpiar proyecto
flutter clean

# Limpiar y reinstalar dependencias
flutter clean; flutter pub get

# Limpiar y compilar
flutter clean; flutter build apk --release
```

## 📊 Información del Proyecto

```powershell
# Ver información del proyecto
flutter pub deps

# Ver árbol de dependencias
flutter pub deps --tree

# Ver problemas de dependencias
flutter pub deps --no-dev
```

## 🔄 Comandos Específicos para este Proyecto

```powershell
# Navegar al proyecto
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"

# Instalar dependencias
flutter pub get

# Ejecutar en modo desarrollo
flutter run

# Compilar APK final
flutter build apk --release

# Ubicación del APK compilado
explorer build\app\outputs\flutter-apk\
```

## 📲 Instalar APK en Dispositivo

```powershell
# Con dispositivo conectado por USB
flutter install

# Instalar APK específico
adb install build\app\outputs\flutter-apk\app-release.apk

# Desinstalar app
adb uninstall com.wilmer.cumple_amor

# Ver dispositivos conectados
adb devices
```

## 🛠️ Solución de Problemas Comunes

```powershell
# Si hay errores de Gradle
cd android; .\gradlew clean; cd ..

# Si hay problemas con dependencias
flutter pub cache repair
flutter pub get

# Si Flutter no reconoce el SDK
flutter config --android-sdk "C:\Users\TU_USUARIO\AppData\Local\Android\Sdk"

# Aceptar licencias de Android
flutter doctor --android-licenses

# Reiniciar servidor Dart
flutter pub global run devtools
```

## 📝 Editar Configuración

```powershell
# Abrir proyecto en VS Code
code .

# Abrir en Android Studio
studio .

# Editar archivo principal
code lib\main.dart
```

## 🎨 Personalización

```powershell
# Cambiar nombre de la app
# Edita: android\app\src\main\AndroidManifest.xml
# Busca: android:label="Feliz Cumpleaños Mi Amor"

# Cambiar icono
# Reemplaza: android\app\src\main\res\mipmap-*/ic_launcher.png

# Cambiar ID de aplicación
# Edita: android\app\build.gradle
# Busca: applicationId "com.wilmer.cumple_amor"
```

## 🚀 Workflow Completo de Compilación

```powershell
# 1. Navegar al proyecto
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"

# 2. Copiar archivos multimedia (si aún no lo has hecho)
.\copiar_archivos.ps1

# 3. Limpiar proyecto
flutter clean

# 4. Instalar dependencias
flutter pub get

# 5. Verificar que todo esté bien
flutter doctor
flutter analyze

# 6. Compilar APK
flutter build apk --release

# 7. Ubicar el APK
explorer build\app\outputs\flutter-apk\

# 8. Instalar en dispositivo (opcional)
flutter install
```

## 💡 Tips Útiles

- Usa `flutter run` durante desarrollo para ver cambios en tiempo real
- Usa `flutter build apk --split-per-abi` para APKs más pequeños
- Siempre ejecuta `flutter pub get` después de modificar `pubspec.yaml`
- Usa `flutter clean` si encuentras errores extraños
- Revisa `flutter doctor` regularmente para mantener todo actualizado

---

Guarda este archivo como referencia rápida 📌
