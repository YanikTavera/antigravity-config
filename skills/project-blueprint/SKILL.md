---
name: project-blueprint
description: >
  Establishes the foundational 8-document engineering blueprint before writing code
  (PRD, Design System, Architecture, Database, Security, Code Style, Testing, and
  AGENTS.md + Glossary) following PLAN -> SPECIFY -> BUILD -> TEST. Use when starting
  a brand-new project or structuring an undocumented codebase so AI agents stop
  inventing requirements, schemas, or conventions.
---

# Project Blueprint (8 Documentos Base Antes de Programar)

Si un agente de IA inventa arquitectura, columnas, estilos o reglas de negocio al programar, casi siempre es porque el proyecto no tiene sus documentos fundacionales escritos. Esta skill crea o audita el **blueprint mínimo viable de 8 documentos** en `docs/` (y `AGENTS.md` en la raíz) antes de escribir la primera línea de código de producción.

## Flujo de Trabajo: `PLAN -> SPECIFY -> BUILD -> TEST`

1. **Reconocimiento:** Verifica qué documentos ya existen en el repositorio (`docs/`, `AGENTS.md`, `GEMINI.md`, `DESIGN.md`, `schema.sql`, etc.). Nunca sobrescribas documentos existentes sin permiso.
2. **Alineación breve (si faltan definiciones):** Si la idea todavía es vaga, apoya el paso previo con `interview-me` (o `/grill-me`) para fijar objetivo, usuarios, restricciones y **qué queda fuera de alcance**.
3. **Generar los documentos necesarios (según el tamaño del proyecto):**
   - **Nivel Core (4 documentos indispensables — MVP rápido):**
     1. `docs/01-prd.md` — Producto (problema, usuarios, alcance y explícitamente qué queda fuera).
     2. `docs/02-design-system.md` (o `DESIGN.md`) — Sistema visual, tipografía, tokens, componentes y estados.
     3. `docs/03-architecture.md` — Stack, límites de módulos, flujo frontend/backend y dependencias externas.
     4. `AGENTS.md` — Cómo debe trabajar la IA en este repo (comandos, reglas, estilo, límites y punteros a docs).
   - **Nivel Producción (8 documentos completos — apps con datos, usuarios o pagos):**
     5. `docs/04-database.md` — Motor exacto (PostgreSQL / SQL Server / MySQL / MongoDB), entidades, relaciones, índices, migraciones y políticas RLS/acceso.
     6. `docs/05-security.md` — Autenticación, autorización (RBAC/ownership), cookies/sesiones, rate limiting, manejo de secretos, cumplimiento legal (`web-legal-compliance`) y modelo de amenazas.
     7. `docs/06-code-style.md` — Convenciones de nombrado, estructura de carpetas, linter/formatter y reglas de simplicidad (YAGNI).
     8. `docs/07-testing.md` — Qué no puede fallar nunca (flujos críticos), pirámide de pruebas, comandos exactos de test y criterios de aceptación.
   - **Opcional recomendado en dominios complejos:** `docs/GLOSSARY.md` (lenguaje ubicuo: términos exactos del negocio para que variables, tablas y conversaciones usen el mismo vocabulario y ahorren tokens).
4. **Plantillas exactas:** Lee [references/8-docs-template.md](references/8-docs-template.md) para generar cada documento de forma concisa, accionable y sin relleno genérico.
5. **Integración con el ecosistema:**
   - Una vez aprobado el blueprint, puedes generar un mapa visual previo al código con `floorplan` (modo blueprint), auditar el diseño sin sesgo con `egm`, y bajar cada módulo a tareas verificables con `planning-and-task-breakdown` y `test-driven-development`.

## Reglas de Calidad

- **Cero relleno genérico:** Cada documento debe ser corto, concreto y específico del proyecto (1–2 pantallas máximo por archivo).
- **Motor y stack explícitos:** Nunca dejar "base de datos SQL" ambiguo; declarar versión y motor exacto.
- **Fuera de alcance explícito:** Todo PRD debe listar qué **NO** se construye en esta fase para evitar *scope creep*.
- **Sin secretos ni PII:** Ningún documento de arquitectura o entorno puede incluir credenciales reales.
