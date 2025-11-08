# 📱 GUÍA COMPLETA PARA COMPILAR TU APK

## Paso 1: Instalar Flutter

### Windows:

1. **Descargar Flutter:**
   - Ve a: https://docs.flutter.dev/get-started/install/windows
   - Descarga el archivo ZIP de Flutter SDK
   - Extrae el archivo en `C:\src\flutter` (o donde prefieras)

2. **Agregar Flutter al PATH:**
   - Busca "Variables de entorno" en Windows
   - En "Variables del sistema", busca "Path"
   - Agrega: `C:\src\flutter\bin`

3. **Verificar instalación:**
   ```powershell
   flutter doctor
   ```

4. **Instalar Android Studio:**
   - Descarga desde: https://developer.android.com/studio
   - Instala y abre Android Studio
   - Ve a: File > Settings > Plugins
   - Instala los plugins: Flutter y Dart

5. **Configurar Android SDK:**
   - En Android Studio: Tools > SDK Manager
   - Instala Android SDK 33 o superior
   - Instala Android SDK Command-line Tools

## Paso 2: Preparar tu proyecto

1. **Copiar archivos multimedia:**
   
   Copia tus archivos a estas carpetas:
   
   ```
   cumple_amor_flutter/
   ├── assets/
   │   ├── images/
   │   │   ├── fondo_cumple.jpg
   │   │   ├── foto_de_dos.jpg
   │   │   ├── corazon_brillante.png
   │   │   ├── corazon_pequeno.png
   │   │   └── regalo.png
   │   └── audio/
   │       └── cumple_cancion.wav
   ```

   **IMPORTANTE:** Si no tienes alguna imagen, no hay problema. La app mostrará iconos por defecto.

2. **Abrir el proyecto:**
   ```powershell
   cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"
   ```

3. **Instalar dependencias:**
   ```powershell
   flutter pub get
   ```

## Paso 3: Compilar el APK

### Opción 1: APK Universal (más grande, funciona en todos los dispositivos)

```powershell
flutter build apk --release
```

El APK estará en:
```
build\app\outputs\flutter-apk\app-release.apk
```

### Opción 2: APKs optimizados (más pequeños, uno por arquitectura)

```powershell
flutter build apk --split-per-abi
```

Los APKs estarán en:
```
build\app\outputs\flutter-apk\
├── app-armeabi-v7a-release.apk  (para teléfonos antiguos)
├── app-arm64-v8a-release.apk    (para teléfonos modernos - RECOMENDADO)
└── app-x86_64-release.apk       (para emuladores/tablets)
```

**RECOMENDACIÓN:** Usa `app-arm64-v8a-release.apk` para la mayoría de teléfonos modernos.

## Paso 4: Instalar en tu teléfono

### Método 1: Cable USB

1. Conecta tu teléfono por USB
2. Habilita "Depuración USB" en Opciones de Desarrollador
3. Ejecuta:
   ```powershell
   flutter install
   ```

### Método 2: Manual

1. Copia el archivo APK a tu teléfono
2. En tu teléfono, ve a Configuración > Seguridad
3. Habilita "Instalar aplicaciones de origen desconocido"
4. Abre el archivo APK desde el gestor de archivos
5. Presiona "Instalar"

## Paso 5: Probar la aplicación

1. Abre la app "Feliz Cumpleaños Mi Amor"
2. Verás la pantalla con corazones cayendo
3. Presiona el botón "Ver tu sorpresa"
4. Disfruta del mensaje romántico con música 💖

## 🔧 Solución de problemas comunes

### Error: "Flutter command not found"
**Solución:** Flutter no está en el PATH. Revisa el Paso 1.

### Error: "Unable to locate Android SDK"
**Solución:** 
```powershell
flutter config --android-sdk "C:\Users\TU_USUARIO\AppData\Local\Android\Sdk"
```

### Error: "License not accepted"
**Solución:**
```powershell
flutter doctor --android-licenses
```
Acepta todas las licencias presionando 'y'

### La música no se reproduce
**Solución:** Asegúrate de que `cumple_cancion.wav` esté en `assets/audio/`

### Las imágenes no se ven
**Solución:** Verifica que las imágenes estén en `assets/images/` y ejecuta:
```powershell
flutter clean
flutter pub get
flutter build apk --release
```

## 📊 Tamaños aproximados de APK

- APK universal: ~20-30 MB
- APK arm64-v8a: ~15-20 MB
- APK armeabi-v7a: ~15-20 MB

## ✅ Checklist antes de compilar

- [ ] Flutter instalado y configurado
- [ ] Android Studio instalado
- [ ] Archivos multimedia copiados a `assets/`
- [ ] Ejecutado `flutter pub get`
- [ ] Probado con `flutter run` (opcional)
- [ ] Listo para compilar con `flutter build apk`

## 🎉 ¡Listo!

Ahora tienes tu APK compilado y listo para instalar en cualquier teléfono Android.

---

**¿Necesitas ayuda?** Revisa la documentación oficial de Flutter: https://docs.flutter.dev
