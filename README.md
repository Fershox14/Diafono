# Diáfono

App de música móvil construida con Flutter.

## Stack (Fase 1)
- **Frontend:** Flutter (Material 3, tema oscuro "Liquid Glass").
- **Persistencia offline:** base de datos local ligera (Hive o Isar) — se integrará en la Fase 2.
- **Arquitectura:** Clean Architecture por feature (`data` / `domain` / `presentation`).

## Estructura
```
lib/
├── core/            # constantes, router (HomeShell), utils (LiquidGlass, nav bar)
├── features/        # inicio, buscar, biblioteca, perfil, reproductor
│   └── <feature>/{data,domain,presentation/{screens,widgets}}
└── themes/          # colores, tipografía y tema global
```
