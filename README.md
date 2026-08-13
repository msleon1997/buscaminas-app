# Mine Retro Adventure

Primera versión de un Buscaminas retro para Flutter. Incluye seis niveles, generación aleatoria de minas, conteo de vecinos, revelado de zonas seguras, banderas, puntuación, temporizador y estados de victoria o derrota.

## Estructura

```
lib/
├── core/theme/                 # Tema y paleta compartida
├── features/home/              # Pantalla de inicio y botones del menú
└── features/game/
    ├── controllers/            # Estado y reglas del juego
    ├── models/                 # Entidades del dominio
    ├── screens/                # Selector de nivel y partida
    └── widgets/                # Tablero, estado y resultado
```

Cada pantalla controla navegación y composición visual; el controlador contiene
la lógica del Buscaminas, y los widgets reutilizables no contienen reglas de
juego.

## Ejecutar

Este directorio contiene el código Dart de la aplicación. Cuando el SDK local de Flutter esté operativo, ejecute desde esta carpeta:

```powershell
flutter create .
flutter pub get
flutter test
flutter run
```

`flutter create .` añade los proyectos de plataforma Android/iOS sin sustituir los archivos de `lib/`.
