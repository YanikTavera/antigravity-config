# Referencia Técnico-Legal: Licencias OSS y Normativa Web en México

Guía de referencia rápida para la skill `web-legal-compliance`.

---

## 1. Matriz de Licencias Open Source (Uso en Proyectos Comerciales/Privados)

| Licencia | ¿Uso comercial? | ¿Obliga a abrir tu código? | Obligaciones principales |
| :--- | :---: | :---: | :--- |
| **0BSD / Unlicense / CC0** | Sí | No | Ninguna (sin obligación de atribución). |
| **MIT / ISC** | Sí | No | Conservar aviso de copyright y texto de licencia (en `THIRD_PARTY_LICENSES.md` o cabecera). |
| **BSD-2-Clause / BSD-3-Clause** | Sí | No | Conservar copyright/licencia; en BSD-3 no usar el nombre del autor para respaldar tu producto sin permiso. |
| **Apache-2.0** | Sí | No | Conservar copyright, licencia y archivo `NOTICE` si existe; indicar cambios si modificas la librería. |
| **SIL OFL 1.1** *(Fuentes)* | Sí | No | Permite auto-hospedaje web comercial. No vender la fuente por sí sola ni redistribuir modificaciones con el mismo nombre reservado. |
| **LGPL-2.1 / LGPL-3.0** | Sí | Solo si modificas la librería | Requiere enlace dinámico o permitir relink; documentar con cuidado. |
| **GPL-2.0 / GPL-3.0** | Sí | **Sí** si distribuyes derivado | Copyleft fuerte. Evitar como dependencia directa en apps propietarias distribuidas. |
| **AGPL-3.0** | Sí | **Sí** incluso en SaaS/web | Copyleft de red: exige liberar código fuente a usuarios que interactúan por red. **Alerta roja** en proyectos cerrados. |
| **CC-BY-NC / NC-SA** | **No** | N/A | Prohibido para cualquier sitio con fines comerciales o de negocio. |

---

## 2. Normativa Clave para Sitios Web y Negocios Digitales en México

### A. Protección de Datos Personales — LFPDPPP
*(Ley Federal de Protección de Datos Personales en Posesión de los Particulares)*

Elementos mínimos de un **Aviso de Privacidad Integral** bien estructurado:
1. **Identidad y domicilio del responsable** (persona física o moral; si es negocio local sin domicilio público completo, al menos nombre del responsable, municipio/alcaldía, entidad federativa y medio de contacto oficial).
2. **Datos personales sometidos a tratamiento** (distinguir clientes web/WhatsApp vs usuarios internos/backoffice, y señalar explícitamente si NO se recaban datos sensibles ni financieros en el sitio).
3. **Finalidades del tratamiento:**
   - *Primarias (necesarias):* atender pedidos, confirmar disponibilidad, coordinar entrega/recolección, operación interna y seguridad/auditoría del sistema.
   - *Secundarias (opcionales):* mercadotecnia o promociones (si no se hacen, declararlo explícitamente).
4. **Uso de tecnologías de rastreo y terceros:**
   - Cookies técnicas estrictamente necesarias (sesión, CSRF) y `sessionStorage`.
   - Servicios de terceros embebidos o enlazados que procesan datos bajo sus propias políticas (ej. Google Maps iframe, WhatsApp/Meta, proveedores de infraestructura cloud como Render o Supabase).
5. **Medios y procedimiento para ejercer derechos ARCO** (Acceso, Rectificación, Cancelación y Oposición) y revocación del consentimiento: correo electrónico dedicado, datos para acreditar identidad y plazo de respuesta legal (20 días hábiles para comunicar determinación y 15 días hábiles adicionales para hacerla efectiva).
6. **Cambios al Aviso de Privacidad:** Indicar la fecha de última actualización y dónde se publicarán modificaciones (la misma URL del aviso).

### B. Propiedad Intelectual y Marcas — LFDA y LFPPI (IMPI)
- **LFDA (Ley Federal del Derecho de Autor):** Protege código fuente, textos originales, ilustraciones SVG, diseño gráfico y fotografías propias desde su creación. Usar fotografías ajenas sin licencia infringe la LFDA.
- **LFPPI (Ley Federal de Protección a la Propiedad Industrial):**
  - El registro de marca ante el **IMPI** otorga exclusividad en México por 10 años renovables dentro de la(s) **Clase(s) de Niza** registradas (ej. Clase 30 para helados/bolis/confitería, Clase 35 para comercio/tienda en línea, Clase 42 para SaaS/software).
  - Antes de invertir en branding o dominio, verificar antecedentes en **MARCIA** (`https://marcia.impi.gob.mx/`).
  - **Marcas de terceros en productos/menús:** Evitar usar marcas registradas de terceros como denominación principal del producto o mostrar sus empaques/logotipos en fotografías. Preferir nombres descriptivos genéricos; si se hace mención referencial a ingredientes reales, acompañarla de deslinde expreso de no afiliación.

### C. Protección al Consumidor — LFPC (PROFECO)
- **Art. 7 y 7 BIS:** Exhibir de forma notoria y visible el **monto total a pagar** en moneda nacional (**MXN**), incluyendo impuestos y cargos aplicables.
- **Art. 76 BIS (Comercio Electrónico):**
  - Confidencialidad de la información del consumidor y seguridad técnica (HTTPS/TLS).
  - Información clara, veraz y suficiente sobre el proveedor, medios de contacto, características del producto/servicio, disponibilidad y condiciones de entrega/cancelación.
  - Prohibición de prácticas engañosas (reseñas fabricadas, precios tachados ficticios, escasez falsa).

### D. Consideraciones Sectoriales Frecuentes
- **Alimentos y bebidas artesanales:** Incluir nota visible de **alérgenos comunes** (lácteos, cacahuate, nueces de árbol, gluten, soya) y manejo de contaminación cruzada.
- **Facturación y fiscal (fuera del código):** Recordar al responsable validar su régimen fiscal ante el SAT (ej. RESICO / Actividad Empresarial) y requisitos sanitarios locales/COFEPRIS según el giro.

---

## 3. Plantilla Base para `THIRD_PARTY_LICENSES.md`

```markdown
# Licencias de Software y Recursos de Terceros

Este proyecto incorpora los siguientes componentes de código abierto y recursos de terceros:

| Componente | Versión | Licencia | Autor / Fuente |
| :--- | :--- | :--- | :--- |
| Nombre librería | x.y.z | MIT | Autor (URL oficial) |

## Textos de Licencias Aplicables
- **MIT / BSD / Apache-2.0 / SIL OFL 1.1:** (incluir avisos de copyright requeridos por cada componente distribuido en el frontend o repositorio).
```
