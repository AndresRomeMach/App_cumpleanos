import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';
import '../widgets/corazon_animado.dart';
import '../widgets/boton_pulso.dart';
import '../models/corazon_data.dart';

class CumpleScreen extends StatefulWidget {
  const CumpleScreen({super.key});

  @override
  State<CumpleScreen> createState() => _CumpleScreenState();
}

class _CumpleScreenState extends State<CumpleScreen>
    with TickerProviderStateMixin {
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  String _mensajeMostrado = '';
  int _charIndex = 0;
  bool _botonPresionado = false;
  bool _mostrarCorazonFinal = false;
  Timer? _timerEscritura;
  
  late AnimationController _fadeController;
  late AnimationController _corazonController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _corazonAnimation;

  final String _textoCompleto = 
      "Feliz cumpleaños, mi catira hermosa.\n\n"
      "Te deseo lo mejor para tú vida mi amor, eres un gran ser humano soy muy afortunado de haberte conocido. "
      "Un año mas de vida, de experiencias y vivencias, que se te cumplan todos los deseos de tu corazón mi amor. "
      "No olvides que TE AMO Cumpleañera mia, Te Adoro con mi alma y siempre vas a estar en mi corazón. "
      "Este es el primero de muchos regalos que vas a recibir de todas las personas que te aman. "
      "Nunca olvides que eres muy importante para mi vida, y este regalo que lo hice con mucho cariño y amor es una prueba de ello. "
      "Te amo más de lo que las palabras pueden expresar. PD: Tú novio, marido, esposo, TÚ TODO.";

  // Lista de corazones animados
  final List<CorazonData> _corazones = [];

  @override
  void initState() {
    super.initState();
    
    // Inicializar controladores de animación
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _corazonController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeOut),
    );
    
    _corazonAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _corazonController, curve: Curves.easeIn),
    );

    // Inicializar corazones cayendo
    _inicializarCorazones();
    
    // Cargar música (opcional, se reproducirá al presionar el botón)
    _cargarMusica();
  }

  void _inicializarCorazones() {
    final random = Random();
    for (int i = 0; i < 25; i++) {
      _corazones.add(CorazonData(
        x: random.nextDouble(),
        y: random.nextDouble() * -0.3 - 0.1,
        velocidad: 0.001 + random.nextDouble() * 0.002,
      ));
    }
  }

  Future<void> _cargarMusica() async {
    try {
      // Intentar cargar el archivo de audio
      // Asegúrate de tener el archivo en assets/audio/cumple_cancion.wav
      await _audioPlayer.setSource(AssetSource('audio/cumple_cancion.wav'));
      await _audioPlayer.setVolume(0.7);
    } catch (e) {
      debugPrint('No se pudo cargar la música: $e');
    }
  }

  void _mostrarMensaje() async {
    if (_botonPresionado) return;
    
    setState(() {
      _botonPresionado = true;
    });

    // 🔹 Vibrar
    _vibrarCelular();
    
    // 🔹 Reproducir música
    try {
      await _audioPlayer.resume();
    } catch (e) {
      debugPrint('Error al reproducir música: $e');
    }
    
    // 🔹 Fade out del botón
    _fadeController.forward();
    
    // 🔹 Iniciar efecto de escritura
    _timerEscritura = Timer.periodic(
      const Duration(milliseconds: 50),
      (timer) {
        if (_charIndex < _textoCompleto.length) {
          setState(() {
            _mensajeMostrado += _textoCompleto[_charIndex];
            _charIndex++;
          });
        } else {
          timer.cancel();
          // Mostrar corazón final
          setState(() {
            _mostrarCorazonFinal = true;
          });
          _corazonController.forward();
        }
      },
    );
  }

  void _vibrarCelular() async {
    try {
      bool? tieneVibracion = await Vibration.hasVibrator();
      if (tieneVibracion == true) {
        Vibration.vibrate(duration: 200);
      }
    } catch (e) {
      debugPrint('Vibración no disponible: $e');
    }
  }

  @override
  void dispose() {
    _timerEscritura?.cancel();
    _fadeController.dispose();
    _corazonController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Scaffold(
      body: Stack(
        children: [
          // 🔹 Fondo
          Positioned.fill(
            child: Image.asset(
              'assets/images/fondo_cumple.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.pink.shade200,
                        Colors.purple.shade200,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔹 Corazones cayendo animados
          ...List.generate(_corazones.length, (index) {
            return CorazonAnimado(
              key: ValueKey('corazon_$index'),
              data: _corazones[index],
            );
          }),

          // 🔹 Foto de ustedes
          Positioned(
            top: size.height * 0.12,
            left: size.width * 0.2,
            right: size.width * 0.2,
            child: Container(
              height: size.height * 0.27,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/foto_de_dos.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.favorite,
                          size: 80,
                          color: Colors.pink,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // 🔹 Mensaje con efecto de escritura
          Positioned(
            top: size.height * 0.40,
            left: size.width * 0.05,
            right: size.width * 0.05,
            child: Container(
              height: size.height * 0.42,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: SingleChildScrollView(
                child: Stack(
                  children: [
                    // Borde negro (sombra)
                    Text(
                      _mensajeMostrado,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        height: 1.32,
                        fontWeight: FontWeight.w500,
                        shadows: List.generate(
                          8,
                          (index) => Shadow(
                            color: Colors.black,
                            offset: Offset(
                              cos(index * pi / 4) * 2,
                              sin(index * pi / 4) * 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Texto blanco principal
                    Text(
                      _mensajeMostrado,
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        height: 1.32,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 🔹 Botón con animación de pulso
          if (!_botonPresionado)
            Positioned(
              bottom: size.height * 0.05,
              left: size.width * 0.2,
              right: size.width * 0.2,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: BotonPulso(
                  onPressed: _mostrarMensaje,
                ),
              ),
            ),

          // 🔹 Corazón final
          if (_mostrarCorazonFinal)
            Positioned(
              bottom: size.height * 0.20,
              left: size.width * 0.5 - 40,
              child: FadeTransition(
                opacity: _corazonAnimation,
                child: ScaleTransition(
                  scale: _corazonAnimation,
                  child: Image.asset(
                    'assets/images/corazon_pequeno.png',
                    width: 80,
                    height: 80,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.favorite,
                        size: 80,
                        color: Colors.pink,
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
