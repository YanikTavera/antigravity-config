---
name: web-legal-compliance
description: >-
  Audits web applications, landing pages, SaaS, and e-commerce projects for
  technical-legal compliance before launch or during development: open-source
  software licenses (MIT/BSD/Apache/GPL/AGPL), copyright of fonts/icons/images,
  trademarks and third-party brand usage (IMPI/LFPPI), personal data protection
  and cookies (LFPDPPP Mexico / GDPR), and consumer/e-commerce transparency
  (PROFECO/LFPC). Use whenever the user asks to review legal compliance,
  copyright, licenses, privacy notices, terms of service, or pre-production
  legal readiness.
---

# Auditoría Técnico-Legal Web (`web-legal-compliance`)

Esta skill implementa el pilar de **Cumplimiento Legal en Línea** (junto con **Arquitectura** y **Seguridad**) en cualquier desarrollo web o móvil.

> **Regla de transparencia obligatoria:** Al presentar hallazgos al usuario, aclara siempre que se trata de una **auditoría técnico-legal de ingeniería de software** y que **no sustituye la asesoría formal de un abogado** especialista en propiedad intelectual, protección de datos o derecho mercantil.

Para matrices detalladas de licencias OSS, artículos clave de leyes en México (LFPDPPP, LFDA, LFPPI/IMPI, LFPC/PROFECO) y plantillas de atribución, consulta [mexico-and-oss-checklist.md](./references/mexico-and-oss-checklist.md).

---

## Procedimiento de Auditoría (6 Fases)

Ejecuta las fases en orden, inspeccionando archivos reales del repositorio (nunca asumas ni inventes hallazgos).

### Fase 1: Licencias Open Source y Propiedad del Código
1. **Dependencias backend y frontend:** Inspecciona archivos de lock y manifiestos (`composer.lock`, `composer.json`, `package-lock.json`, `pnpm-lock.yaml`, `package.json`, `requirements.txt`, `go.mod`, `Dockerfile`).
2. **Clasificación de licencias:**
   - Identifica si existen licencias **copyleft fuertes** (`GPL`, `AGPL`) o licencias no comerciales (`CC-NC`, propietarios restringidos) que puedan entrar en conflicto con software comercial privado.
   - Verifica las obligaciones de atribución de licencias permisivas (`MIT`, `BSD-2/3`, `Apache-2.0`, `ISC`) y `0BSD`.
3. **Activos minificados/vendored (`public/js/`, `public/css/`, `vendor/`):** Revisa las cabeceras de librerías copiadas manualmente; si un CDN/minificador eliminó el aviso de copyright MIT/BSD o dejó comentarios `sourceMappingURL` rotos, señálalo para restaurar atribución en `THIRD_PARTY_LICENSES.md`.
4. **Licencia y metadatos raíz del proyecto:** Verifica `LICENSE`, `composer.json` y `package.json` para asegurar que no conserven el nombre/copyright de un *starter template* (ej. `codeigniter4/appstarter`, `create-next-app`) y que reflejen la titularidad real del proyecto. Detecta vistas/archivos residuales del framework (ej. `welcome_message.php`).

### Fase 2: Derechos de Autor de Assets (Tipografías, Iconos, Imágenes y Multimedia)
1. **Tipografías:** Comprueba si las fuentes son auto-hospedadas (`public/fonts/`) o cargadas desde CDN (Google Fonts, Adobe Fonts). Verifica licencia (ej. `SIL OFL 1.1`) y advierte que cargar fuentes desde CDNs de terceros expone la IP del visitante.
2. **Iconos y SVGs:** Identifica el origen (propios, Heroicons MIT, Lucide ISC, FontAwesome, iconos de marcas de terceros).
3. **Imágenes y fotos dinámicas (Storage / S3 / Supabase):** Verifica que no haya imágenes con marca de agua, scrapeadas o sin licencia comercial. Documenta la política de subir solo fotos propias o con licencia comercial verificada.

### Fase 3: Propiedad Industrial y Marcas Registradas (IMPI / LFPPI)
1. **Marcas de terceros en código, catálogos y seeds:** Busca nombres de marcas notorias o registradas de terceros usados como nombre principal de productos, sabores, servicios o URLs (ej. en seeders, vistas, descripciones o fotos de empaques).
   - Recomienda preferentemente **nombres descriptivos propios/genéricos** (cero riesgo) o, si se mencionan ingredientes reales de forma referencial, exigir ausencia de logotipos/empaques de terceros y agregar un **deslinde explícito de no afiliación**.
2. **Marca y logotipo propio:** Recuerda que `©` (derecho de autor) protege el diseño/código automáticamente, pero el **nombre comercial y logotipo** requieren verificación previa (en México: búsqueda fonética/figurativa en **MARCIA** del IMPI) y registro en la clase de Niza correspondiente para obtener exclusividad y evitar infracciones involuntarias.
3. **Logotipos de plataformas integradas (WhatsApp, Google, Meta, Stripe, etc.):** Confirma que se usen únicamente con fines funcionales (botón de acción/enlace) sin alterar su diseño ni fusionarlos con el logo propio.

### Fase 4: Privacidad, Protección de Datos Personales y Cookies (LFPDPPP / GDPR)
1. **Inventario real de PII (Datos Personales):** Inspecciona migraciones, modelos, controladores, sesiones y logs (`usuarios`, `clientes`, `pedidos`, `audit_logs`, `sessions`) para listar qué datos personales se almacenan (nombre, correo, teléfono, domicilio, RFC, dirección IP, User-Agent).
2. **Terceros, rastreadores y embeds:** Busca URLs externas en vistas y scripts (`https://`, `<iframe>`, `<script src>`, Google Maps, Google Analytics, Meta Pixel, YouTube, WhatsApp `wa.me`, pasarelas de pago).
3. **Cookies y almacenamiento local:** Distingue cookies **estrictamente técnicas/necesarias** (sesión, CSRF) y `sessionStorage`/`localStorage` frente a cookies de analítica o publicidad (estas últimas requieren consentimiento previo).
4. **Exposición accidental de datos:** Revisa si hay direcciones físicas, coordenadas de mapa, teléfonos o correos personales *hardcodeados* en código fuente que deberían vivir solo en `.env`.
5. **Aviso de Privacidad:** Verifica si existe una ruta pública visible en el footer (`/aviso-de-privacidad` o similar) que informe: identidad del responsable, datos recabados, finalidades, terceros/encargados (hosting, BD, mapas, mensajería), uso de cookies técnicas y canal para ejercer **derechos ARCO** (Acceso, Rectificación, Cancelación y Oposición).

### Fase 5: Consumidor, Comercio Electrónico y Normativas Sectoriales (PROFECO / LFPC)
1. **Transparencia de precios y disponibilidad:** Comprueba que los precios muestren la moneda clara (ej. MXN), aclaren si son precios finales con impuestos aplicables y eviten *dark patterns* (reseñas inventadas, descuentos falsos, contadores de urgencia ficticios).
2. **Términos y Condiciones de Uso/Pedido (`/terminos`):** Verifica existencia de reglas claras sobre confirmación de pedidos, disponibilidad, métodos de pago, entregas y cancelaciones.
3. **Avisos sectoriales:** Si el proyecto maneja alimentos/bebidas, recomienda incluir una **nota de alérgenos** (lácteos, cacahuate, nueces, gluten, etc.); si maneja salud, finanzas o menores de edad, señalar los requisitos regulatorios adicionales correspondientes.

### Fase 6: Entrega de Reporte y Plan de Remediación
Presenta siempre el resultado con esta estructura clara:
1. **Disclaimer técnico-legal** breve.
2. **Tabla Semáforo Ejecutivo** (`🟢 Cumple`, `🟡 Parcial`, `🟠 Atención`, `🔴 Bloqueante`) por cada área auditada.
3. **Hallazgos con evidencia exacta** (enlaces a archivos y líneas concretas del repositorio).
4. **Acciones concretas priorizadas**, separando:
   - *Correcciones en código/repositorio* (vistas legales, `THIRD_PARTY_LICENSES.md`, `LICENSE`, limpieza de metadatos/defaults).
   - *Trámites/decisiones fuera del código* (consulta en MARCIA/IMPI, datos del responsable y correo ARCO, política interna de fotos).

---

## Validación Post-Remediación

Cuando implementes correcciones legales en un proyecto, verifica antes de cerrar:
- [ ] Las rutas legales públicas (`/aviso-de-privacidad`, `/terminos`, etc.) cargan con código `200`, sin requerir login, con diseño responsivo mobile-first y enlace accesible desde el footer.
- [ ] No se introdujeron scripts externos ni rastreadores nuevos al añadir páginas legales.
- [ ] `THIRD_PARTY_LICENSES.md` cubre todas las librerías de producción, activos vendored en `public/`, iconos y fuentes.
- [ ] `LICENSE` y manifiestos (`composer.json` / `package.json`) reflejan correctamente la titularidad del proyecto.
- [ ] No quedan datos personales o ubicaciones sensibles *hardcodeadas* fuera de `.env` sin confirmación explícita del usuario.
