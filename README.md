# ARTLINKS

Páginas tipo Linktree para **llaveros NFC**. Cada llavero lleva un código fijo; el cliente lo escanea, configura su página y la protege con un **PIN** (sin correo ni registro). Nunca te devuelve el llavero.

_Un diseño de Carlos Arturo Valdez C._

## Cómo funciona

1. Entras a tu **panel administrativo** (oculto): `https://greenpower21.github.io/artlinks/#/vendedor`. Requiere **login + 2FA**, se cierra solo a los 30 min y solo se usa en un lugar a la vez.
2. Generas un **código** único por llavero (opcionalmente con una **etiqueta**: nº de cliente o nombre). Solo los códigos que tú generas pueden reclamarse.
3. Grabas en el chip NFC la dirección: `https://greenpower21.github.io/artlinks/#/u/CODIGO`
4. El cliente escanea el llavero → ve **"🎉 ¡Felicidades por tu llavero!"** → llena su info y elige un **PIN**.
5. Cuando quiera cambiar algo, escanea de nuevo, pulsa **✏️ Editar** y escribe su PIN.
6. Desde el panel ves a todos los **registrados**, puedes **resetear el PIN** de un cliente o **desactivar** un llavero perdido. Cualquier visitante solo ve la página; sin PIN no puede editar.

## Archivos

| Archivo | Para qué |
|---|---|
| `index.html` | La app completa (una sola página). |
| `config.js` | URL y clave pública de Supabase + nombre del sitio. **Es pública, no hay secreto.** |
| `supabase-nfc.sql` | Base de datos del modelo NFC con PIN (córrelo primero). |
| `supabase-admin.sql` | Panel admin: login, ver registrados, etiquetas, resetear PIN, desactivar, sesión única. Córrelo después. |
| `supabase-security.sql` | Límites de datos y bloqueo de PIN. Córrelo después del panel. |
| `supabase-fix-criticos.sql` | PIN, 2FA del administrador y permisos de fotos. **Córrelo al final.** |
| `supabase-setup.sql` | Esquema viejo con cuentas por correo (ya no se usa). |
| `email-confirmacion.html` | Plantilla de correo amable (solo si algún día activas cuentas por correo). |

## Montarlo desde cero

1. Crea un proyecto en [supabase.com](https://supabase.com).
2. En **SQL Editor** pega y ejecuta `supabase-nfc.sql`.
3. En **Storage** se crea el bucket `avatars` (fotos, máx. 5 MB) con el mismo SQL.
4. Copia tu **Project URL** y la **anon/publishable key** (Settings → API) y pégalas en `config.js`.
5. Sube todo a GitHub y activa **Pages** (Settings → Pages → Branch `main` / `root`).

## Seguridad

- El PIN se guarda **cifrado** (bcrypt); nadie puede leerlo.
- El público solo puede **leer** las páginas; toda escritura pasa por funciones del servidor que verifican el PIN (`claim_page`, `edit_page`, `check_pin`).

## Probar en local

```powershell
cd milink
python -m http.server 8000
```

Abre `http://127.0.0.1:8000/#/u/mi-codigo-de-prueba`.

## Características

- Nombre, empresa, bio, teléfono, correo, ubicación con enlace a mapa.
- Redes sociales con **iconos reales** (WhatsApp, Instagram, Facebook y más).
- Botones de enlaces personalizados.
- Foto de perfil (subida hasta 5 MB).
- **Paletas de colores** listas (Nocturno, Rosa, Esmeralda, Oro, Púrpura, Océano, Atardecer, Día, Crema, Menta) o colores a tu gusto.
- Responsivo para teléfono.
