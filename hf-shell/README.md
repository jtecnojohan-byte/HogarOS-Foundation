# HF Shell

Primer prototipo gráfico de HogarOS Foundation, construido con Qt 6, QML y C++.

## Estado: 0.1.0

- Ventana principal Qt Quick.
- Identidad visual oscura inicial.
- Panel superior y dock de demostración.
- Empaquetado Nix para integrar el prototipo en la ISO.

## Desarrollo

    cmake -S . -B build -G Ninja
    cmake --build build
    ./build/hf-shell

## Próximos hitos

1. HF Core y supervisor de módulos.
2. Panel y dock funcionales.
3. Lanzador y configuración.
4. Integración con KWin, Wayland y D-Bus.
