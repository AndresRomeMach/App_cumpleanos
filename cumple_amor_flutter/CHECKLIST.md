# ✅ CHECKLIST: De Kivy a Flutter APK

## 📋 Progreso General: [ ] 0/15 completados

---

## 🎯 FASE 1: Preparación (4 pasos)

### [ ] 1. Leer Documentación
- [ ] Abrir `EMPEZAR_AQUI.md` y leerlo completo
- [ ] Revisar `README.md` para entender el proyecto
- [ ] Guardar `INSTRUCCIONES_COMPILACION.md` para referencia

**Tiempo estimado:** 10 minutos

---

### [ ] 2. Verificar Archivos del Proyecto Kivy
```powershell
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor"
dir
```

**Archivos necesarios:**
- [ ] `fondo_cumple.jpg`
- [ ] `foto_de_dos.jpg`
- [ ] `corazon_brillante.png`
- [ ] `corazon_pequeno.png`
- [ ] `regalo.png`
- [ ] `cumple_cancion.wav` (o .mp3)

**Si falta alguno:** No hay problema, la app mostrará iconos por defecto.

**Tiempo estimado:** 2 minutos

---

### [ ] 3. Copiar Archivos Multimedia

**Opción A - Automática (Recomendada):**
```powershell
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"
.\copiar_archivos.ps1
```

**Opción B - Manual:**
Seguir instrucciones en `COPIAR_ARCHIVOS.md`

**Verificar:**
```powershell
dir assets\images
dir assets\audio
```

- [ ] 5 archivos en `assets/images/`
- [ ] 1 archivo en `assets/audio/`

**Tiempo estimado:** 3 minutos

---

### [ ] 4. Verificar Estructura del Proyecto Flutter
```powershell
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"
dir
```

**Carpetas que debes ver:**
- [ ] `lib/`
- [ ] `assets/`
- [ ] `android/`
- [ ] Archivos `.md` de documentación

**Tiempo estimado:** 1 minuto

---

## 🔧 FASE 2: Instalación de Flutter (5 pasos)

### [ ] 5. Descargar Flutter

**URL:** https://docs.flutter.dev/get-started/install/windows

- [ ] Descargar Flutter SDK (archivo .zip)
- [ ] Extraer en `C:\src\flutter`
- [ ] Verificar que existe: `C:\src\flutter\bin\flutter.bat`

**Tiempo estimado:** 10 minutos (según velocidad de internet)

---

### [ ] 6. Agregar Flutter al PATH

**Pasos:**
1. [ ] Presionar `Win + R`, escribir `sysdm.cpl` y Enter
2. [ ] Ir a pestaña "Opciones avanzadas"
3. [ ] Clic en "Variables de entorno"
4. [ ] En "Variables del sistema", seleccionar "Path"
5. [ ] Clic en "Editar"
6. [ ] Clic en "Nuevo"
7. [ ] Agregar: `C:\src\flutter\bin`
8. [ ] Clic en "Aceptar" en todas las ventanas
9. [ ] **Reiniciar PowerShell/Terminal**

**Verificar:**
```powershell
flutter --version
```

- [ ] Muestra la versión de Flutter (no error)

**Tiempo estimado:** 3 minutos

---

### [ ] 7. Instalar Android Studio

**URL:** https://developer.android.com/studio

- [ ] Descargar Android Studio
- [ ] Instalar con opciones por defecto
- [ ] Abrir Android Studio
- [ ] Completar el asistente de configuración inicial

**Tiempo estimado:** 15 minutos

---

### [ ] 8. Configurar Android SDK

**En Android Studio:**

1. [ ] File → Settings (o Configure → Settings)
2. [ ] Appearance & Behavior → System Settings → Android SDK
3. [ ] Pestaña "SDK Platforms"
4. [ ] Marcar: Android 13.0 (API 33) o superior
5. [ ] Pestaña "SDK Tools"
6. [ ] Marcar:
   - [ ] Android SDK Command-line Tools
   - [ ] Android SDK Platform-Tools
   - [ ] Android SDK Build-Tools
7. [ ] Clic en "Apply" y esperar descarga

**Tiempo estimado:** 10 minutos (según internet)

---

### [ ] 9. Instalar Plugins de Flutter en Android Studio

**En Android Studio:**

1. [ ] File → Settings → Plugins
2. [ ] Buscar "Flutter"
3. [ ] Clic en "Install" en el plugin Flutter
4. [ ] Aceptar instalar también "Dart"
5. [ ] Reiniciar Android Studio

**Tiempo estimado:** 5 minutos

---

### [ ] 10. Verificar Instalación de Flutter

```powershell
flutter doctor
```

**Checklist de `flutter doctor`:**
- [ ] ✓ Flutter (Channel stable)
- [ ] ✓ Android toolchain
- [ ] ✓ Android Studio
- [ ] ⚠️ VS Code (opcional)
- [ ] ⚠️ Connected device (opcional por ahora)

**Si hay advertencias en Android Licenses:**
```powershell
flutter doctor --android-licenses
```
- [ ] Presionar `y` y Enter en todas las licencias

**Tiempo estimado:** 5 minutos

---

## 🏗️ FASE 3: Compilación (3 pasos)

### [ ] 11. Instalar Dependencias del Proyecto

```powershell
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"
flutter pub get
```

**Verificar:**
- [ ] Mensaje: "Got dependencies!"
- [ ] Sin errores

**Si hay errores:**
```powershell
flutter clean
flutter pub get
```

**Tiempo estimado:** 2 minutos

---

### [ ] 12. Probar en Modo Desarrollo (Opcional pero Recomendado)

**Conectar dispositivo Android por USB** o **iniciar emulador**

```powershell
flutter devices
```

- [ ] Ver al menos un dispositivo listado

```powershell
flutter run
```

**Verificar:**
- [ ] La app se abre en el dispositivo/emulador
- [ ] Ves la pantalla con corazones cayendo
- [ ] El botón funciona
- [ ] La música se reproduce (si copiaste el archivo)
- [ ] El mensaje se escribe

**Tiempo estimado:** 5 minutos

---

### [ ] 13. Compilar APK Release

```powershell
flutter build apk --release
```

**Esperar compilación...**

**Verificar:**
- [ ] Mensaje: "Built build\app\outputs\flutter-apk\app-release.apk"
- [ ] Sin errores

**Alternativa (APKs más pequeños):**
```powershell
flutter build apk --split-per-abi
```

**Tiempo estimado:** 5 minutos

---

## 📱 FASE 4: Instalación en Teléfono (2 pasos)

### [ ] 14. Localizar el APK

```powershell
explorer build\app\outputs\flutter-apk\
```

**Archivos esperados:**
- [ ] `app-release.apk` (si usaste `--release`)
- O varios APKs (si usaste `--split-per-abi`)
  - [ ] `app-armeabi-v7a-release.apk`
  - [ ] `app-arm64-v8a-release.apk`
  - [ ] `app-x86_64-release.apk`

**Tamaño esperado:** 15-20 MB (cada uno)

**Tiempo estimado:** 1 minuto

---

### [ ] 15. Instalar en Teléfono Android

**Opción A - Con USB:**

1. [ ] Conectar teléfono por USB
2. [ ] Habilitar "Depuración USB" en el teléfono
   - Configuración → Acerca del teléfono
   - Tocar "Número de compilación" 7 veces
   - Volver → Opciones de desarrollador
   - Activar "Depuración USB"
3. [ ] Ejecutar:
```powershell
flutter install
```

**Opción B - Manual:**

1. [ ] Copiar APK al teléfono (USB, Bluetooth, Drive, etc.)
2. [ ] En el teléfono:
   - [ ] Configuración → Seguridad
   - [ ] Activar "Instalar apps de orígenes desconocidos"
3. [ ] Abrir el APK desde el gestor de archivos
4. [ ] Tocar "Instalar"

**Verificar:**
- [ ] App instalada con icono visible
- [ ] Nombre: "Feliz Cumpleaños Mi Amor"

**Tiempo estimado:** 3 minutos

---

## 🎉 FASE 5: Prueba Final (1 paso)

### [ ] 16. Probar la Aplicación

**En tu teléfono Android:**

1. [ ] Abrir la app "Feliz Cumpleaños Mi Amor"
2. [ ] Verificar funcionalidades:
   - [ ] Ves el fondo (o gradiente rosa/morado)
   - [ ] Ves la foto de ustedes (o icono de corazón)
   - [ ] Ves corazones cayendo animados
   - [ ] Ves el botón "Ver tu sorpresa" pulsando
3. [ ] Presionar el botón:
   - [ ] El teléfono vibra
   - [ ] El botón desaparece gradualmente
   - [ ] Empieza a escribirse el mensaje
   - [ ] Se reproduce la música (si la copiaste)
4. [ ] Esperar que termine el mensaje:
   - [ ] Aparece un corazón grande al final
   - [ ] Todo se ve hermoso 💖

**Si algo no funciona:** Revisa que copiaste todos los archivos a `assets/`

**Tiempo estimado:** 2 minutos

---

## 📊 Resumen de Tiempo Total

| Fase | Tiempo Estimado |
|------|-----------------|
| Fase 1: Preparación | ~15 minutos |
| Fase 2: Instalación Flutter | ~50 minutos |
| Fase 3: Compilación | ~12 minutos |
| Fase 4: Instalación | ~4 minutos |
| Fase 5: Prueba | ~2 minutos |
| **TOTAL** | **~1.5 horas** |

**Nota:** La primera vez toma más tiempo. Compilaciones futuras serán mucho más rápidas.

---

## 🆘 Solución Rápida de Problemas

### ❌ Si Flutter no se encuentra
```powershell
# Verificar PATH
$env:Path -split ';' | Select-String flutter

# Si no aparece, revisar Paso 6
```

### ❌ Si flutter doctor muestra errores
```powershell
# Aceptar licencias
flutter doctor --android-licenses

# Reinstalar dependencias
flutter pub cache repair
```

### ❌ Si la compilación falla
```powershell
# Limpiar y reintentar
flutter clean
flutter pub get
flutter build apk --release
```

### ❌ Si la app crashea al abrirse
- Verifica que el APK sea `app-arm64-v8a-release.apk` (para teléfonos modernos)
- Revisa que tu Android sea 5.0 o superior

### ❌ Si no se ven las imágenes
- Verifica que copiaste los archivos a `assets/images/`
- Ejecuta `flutter clean` y `flutter build apk --release`

### ❌ Si no se escucha música
- Verifica que `cumple_cancion.wav` esté en `assets/audio/`
- Verifica el volumen del teléfono
- La música puede estar en MP3, cambia la extensión en el código

---

## 🎯 ¿Qué Hacer Después?

### ✅ Misión Cumplida
- [ ] Compartir el APK con tu catira hermosa
- [ ] Ver su reacción 😍
- [ ] Disfrutar el momento 💖

### 🎨 Personalización (Opcional)
- [ ] Cambiar colores del botón
- [ ] Modificar el mensaje
- [ ] Agregar más animaciones
- [ ] Cambiar la música

### 📚 Aprender Más
- [ ] Explorar Flutter: https://flutter.dev/docs
- [ ] Ver tutoriales de Flutter en YouTube
- [ ] Crear más aplicaciones románticas 💝

---

## 💾 Guardar Progreso

**Marca este archivo mientras avanzas:**
- Puedes editar este .md y marcar las [X] completadas
- O imprimir y tachar con un lápiz ✏️
- O mantener abierto en una ventana mientras trabajas

---

## 🌟 ¡Felicitaciones!

Si llegaste hasta aquí y todos los pasos tienen ✓, has:

✅ Convertido exitosamente tu app de Kivy a Flutter
✅ Compilado tu primer APK con Flutter
✅ Creado una hermosa aplicación de cumpleaños
✅ Aprendido los fundamentos de Flutter

**¡Eres increíble! 🎉**

---

<div align="center">

### 💖 Hecho con amor para mi catira hermosa 💖

**Próximo paso:** ¡Entrega la sorpresa! 🎁

</div>
