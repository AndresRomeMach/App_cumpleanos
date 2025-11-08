# 📝 INSTRUCCIONES PARA COPIAR TUS ARCHIVOS

Para que la aplicación funcione correctamente con tus imágenes y música personalizadas, necesitas copiar los siguientes archivos:

## 📁 Estructura de carpetas

```
cumple_amor_flutter/
└── assets/
    ├── images/
    │   ├── fondo_cumple.jpg          ← Copia aquí tu imagen de fondo
    │   ├── foto_de_dos.jpg           ← Copia aquí la foto de ustedes dos
    │   ├── corazon_brillante.png     ← Copia aquí el corazón animado
    │   ├── corazon_pequeno.png       ← Copia aquí el corazón pequeño final
    │   └── regalo.png                ← Copia aquí el icono de regalo
    └── audio/
        └── cumple_cancion.wav        ← Copia aquí tu canción de cumpleaños
```

## 🔄 Cómo copiar desde tu proyecto Kivy

Si tienes los archivos en tu proyecto original de Kivy, cópialos así:

### Desde:
```
cumple_amor/
├── fondo_cumple.jpg
├── foto_de_dos.jpg
├── corazon_brillante.png
├── corazon_pequeno.png
├── regalo.png
└── cumple_cancion.wav
```

### Hacia:
```
cumple_amor_flutter/
└── assets/
    ├── images/
    │   ├── fondo_cumple.jpg
    │   ├── foto_de_dos.jpg
    │   ├── corazon_brillante.png
    │   ├── corazon_pequeno.png
    │   └── regalo.png
    └── audio/
        └── cumple_cancion.wav
```

## ⚙️ Pasos para copiar (Windows)

### Opción 1: Usando el Explorador de Windows

1. Abre dos ventanas del Explorador de archivos
2. En una ventana, navega a: `cumple_amor` (tu proyecto original)
3. En la otra ventana, navega a: `cumple_amor_flutter\assets\images`
4. Arrastra las imágenes desde la primera ventana a la segunda
5. Luego ve a `cumple_amor_flutter\assets\audio`
6. Arrastra el archivo de audio

### Opción 2: Usando PowerShell

Abre PowerShell y ejecuta:

```powershell
# Navega a la carpeta del proyecto original
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor"

# Copia las imágenes
Copy-Item "fondo_cumple.jpg" "..\cumple_amor_flutter\assets\images\"
Copy-Item "foto_de_dos.jpg" "..\cumple_amor_flutter\assets\images\"
Copy-Item "corazon_brillante.png" "..\cumple_amor_flutter\assets\images\"
Copy-Item "corazon_pequeno.png" "..\cumple_amor_flutter\assets\images\"
Copy-Item "regalo.png" "..\cumple_amor_flutter\assets\images\"

# Copia el audio
Copy-Item "cumple_cancion.wav" "..\cumple_amor_flutter\assets\audio\"
```

## ✅ Verificar que los archivos estén copiados

Después de copiar, verifica que tengas esta estructura:

```powershell
cd "c:\Users\andre\OneDrive\Documentos\Proyecto wilmer\cumple_amor_flutter"
dir assets\images
dir assets\audio
```

Deberías ver:
- **En assets\images**: 5 archivos (fondo_cumple.jpg, foto_de_dos.jpg, corazon_brillante.png, corazon_pequeno.png, regalo.png)
- **En assets\audio**: 1 archivo (cumple_cancion.wav)

## ⚠️ Notas importantes

1. **Si no tienes alguna imagen**: No hay problema, la app mostrará un icono por defecto
2. **Si no tienes el audio**: La app funcionará igual, solo sin música
3. **Formatos soportados**:
   - Imágenes: .jpg, .png, .gif
   - Audio: .wav, .mp3, .m4a, .aac

## 🎨 Crear imágenes si no las tienes

Si no tienes las imágenes de corazones o regalo, puedes:

1. **Descargarlas de internet** (busca "heart icon png" o "gift icon png")
2. **Crearlas con Paint/GIMP** con fondo transparente
3. **Usar emojis**: Copia un emoji de corazón o regalo, pégalo en Paint y guárdalo como PNG

## 🎵 Convertir audio a WAV

Si tu canción está en MP3, puedes:

1. **Usar un conversor online**: https://convertio.co/es/mp3-wav/
2. **Cambiar la extensión en el código**: 
   - Abre: `lib\screens\cumple_screen.dart`
   - Busca: `'audio/cumple_cancion.wav'`
   - Cambia a: `'audio/cumple_cancion.mp3'` (o el formato que tengas)

---

Una vez copiados todos los archivos, ya puedes compilar tu APK siguiendo las instrucciones en `INSTRUCCIONES_COMPILACION.md` 🚀
