# Plantillas Base — Los 8 Documentos del Proyecto

Usa estas estructuras concisas al generar cada archivo. Omite secciones irrelevantes y llena siempre con hechos confirmados por el usuario (marca supuestos explícitamente como `[SUPUESTO]`).

---

## 1. `docs/01-prd.md` (Producto / PRD)
- **Problema y objetivo:** Qué problema resuelve y en 1 frase cómo se mide el éxito.
- **Usuarios / Roles:** Quién usa el sistema y qué logra cada rol.
- **Alcance V1 (In-Scope):** Lista priorizada de capacidades indispensables (Must-Have).
- **Fuera de alcance (Out-of-Scope):** Qué NO se construirá en V1.
- **Restricciones:** Presupuesto, plazos, plataformas, cumplimiento legal aplicable.

## 2. `docs/02-design-system.md` (Diseño / UI)
- **Dirección visual y tono:** Identidad del producto (sin look genérico).
- **Tokens base:** Paleta (fondo, superficie, texto, acento, estados semánticos), tipografía, escala de espaciado y radios.
- **Componentes y patrones:** Botones, formularios, tablas, modales, navegación y estados obligatorios (`loading`, `empty`, `error`, `disabled`).
- **Accesibilidad y responsive:** Breakpoints clave y barrera mínima WCAG 2.2 AA.

## 3. `docs/03-architecture.md` (Arquitectura)
- **Stack tecnológico:** Lenguajes, frameworks, versiones y runtime.
- **Mapa de carpetas y módulos:** Qué responsabilidad vive en cada directorio.
- **Flujo de datos e integraciones:** APIs internas, servicios externos, colas/cron y límites de confianza.
- **Decisiones técnicas (ADRs breves):** Por qué se eligió este enfoque y qué alternativas se descartaron.

## 4. `docs/04-database.md` (Base de Datos)
- **Motor exacto:** Ej. PostgreSQL 16 (Supabase), Microsoft SQL Server 2022, MySQL 8, etc.
- **Entidades y relaciones:** Tablas/colecciones clave, llaves primarias/foráneas y cardinalidad.
- **Índices y rendimiento:** Consultas críticas e índices requeridos.
- **Control de acceso y privacidad:** Políticas RLS / permisos de rol, clasificación PII, retención y borrado.
- **Migraciones:** Herramienta y convención de versionado.

## 5. `docs/05-security.md` (Seguridad y Cumplimiento)
- **Autenticación y sesiones:** Mecanismo (cookies `HttpOnly`/`Secure`/`SameSite` firmadas en servidor o tokens), expiración y rotación. Nunca confiar en cookies mutables por el cliente (`role=admin`).
- **Autorización:** Verificación de rol y propiedad (anti-IDOR) en el servidor en cada endpoint.
- **Rate limiting y anti-abuso:** Límites por cuenta + por IP + store compartido en endpoints de login, registro, recuperación y APIs públicas.
- **Secretos y configuración:** Variables en `.env` (gitignored), `.env.example` con placeholders, headers HTTP (CSP, HSTS, CORS restrictivo).
- **Cumplimiento legal:** Licencias OSS, derechos de autor de assets, aviso de privacidad/cookies y transparencia comercial (`web-legal-compliance`).

## 6. `docs/06-code-style.md` (Estilo de Código)
- **Convenciones de nombrado:** Archivos, clases, funciones, variables, rutas y commits.
- **Reglas de diseño:** YAGNI, biblioteca estándar primero, funciones pequeñas, manejo explícito de errores.
- **Herramientas:** Linter, formatter y verificación estática del proyecto.

## 7. `docs/07-testing.md` (Pruebas)
- **Flujos que nunca pueden fallar:** Lista numerada de flujos críticos de negocio y seguridad.
- **Niveles de prueba:** Unitarias, integración, E2E y pruebas de abuso/seguridad.
- **Comandos de ejecución:** Comandos exactos para correr la suite completa y pruebas focalizadas.
- **Definición de hecho (DoD):** Qué debe pasar en verde antes de abrir PR o desplegar.

## 8. `AGENTS.md` (Guía para Agentes IA — raíz del proyecto)
- **Resumen del repo:** Qué hace en 3 líneas y dónde vive cada parte.
- **Comandos clave:** `dev`, `build`, `test`, `lint`, `migrate`.
- **Mapa de documentación:** Enlaces a `docs/01-prd.md` .. `docs/07-testing.md` y `docs/GLOSSARY.md`.
- **Reglas obligatorias del proyecto:** Motor de BD, convenciones Git/PR, archivos prohibidos de modificar y restricciones de seguridad.

## Opcional: `docs/GLOSSARY.md` (Lenguaje Ubicuo)
Tabla simple `Término | Definición exacta | Nombre en código/BD` para eliminar ambigüedad entre negocio, código y prompts.
