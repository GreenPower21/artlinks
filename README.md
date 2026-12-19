# ARTLINKS — plataforma de enlaces (tipo Linktree)

*Un diseño de Carlos Arturo Valdez C.*

Plataforma donde **cualquier persona se registra y crea su propia página de enlaces**.
Cada usuario elige un **nombre de usuario**, y ese es su enlace público (ideal para un
llavero/tarjeta **RFID/NFC**): al escanearlo abre su página; solo el dueño, con su sesión,
puede modificarla.

Frontend estático (GitHub Pages) + Supabase (login + base de datos + almacenamiento). Todo gratis.

## Archivos
- `index.html` — la aplicación completa (registro, login, editor, página pública).
- `config.js` — tus claves públicas de Supabase.
- `supabase-setup.sql` — crea la tabla, la seguridad y el almacenamiento de fotos.
- `email-confirmacion.html` — texto amable del correo de confirmación (para cuando conectes SMTP).

## Qué incluye
- Registro e inicio de sesión por correo.
- Editor visual e intuitivo: nombre, empresa, bio, teléfono, correo, ubicación y colores.
- **Foto de perfil con subida de imagen** (hasta 5 MB) o por enlace.
- **Redes con iconos reales**: Facebook, Instagram, WhatsApp (añadido rápido) + TikTok,
  YouTube, X, LinkedIn, Telegram, sitio web y email.
- Botones de enlaces personalizables.
- Página pública por usuario: `…/#/u/TU-USUARIO`

---

## Puesta en marcha en Supabase (ya hecha en este proyecto)
1. Crear proyecto en https://supabase.com.
2. **SQL Editor → New query** → pegar `supabase-setup.sql` → **Run**
   (crea la tabla `profiles`, las reglas de seguridad y el bucket `avatars`).
3. **Project Settings → API Keys** → copiar *Project URL* y la clave *anon/publishable*
   y pegarlas en `config.js`.
4. Para probar sin esperar correos: **Authentication → Sign In / Providers → Email →
   Confirm email = OFF**.

### Correo de confirmación (para producción)
- El correo integrado de Supabase es solo para pruebas (pocos envíos/hora) y **no se puede
  personalizar** hasta conectar un **SMTP propio**.
- Antes de lanzar al público: **Authentication → Emails → SMTP Settings** → conecta un SMTP
  gratis (Resend, Brevo, etc.), activa **Confirm email**, y en **Templates → Confirm sign up**
  pega el contenido de `email-confirmacion.html`.

---

## Publicar en GitHub Pages
1. Crea un repositorio y sube los archivos de esta carpeta.
2. **Settings → Pages → Branch: `main` / root → Save**.
3. En ~1 min tendrás: `https://TU-USUARIO.github.io/TU-REPO/`

> Importante: en Supabase, **Authentication → URL Configuration**, pon esa URL en
> **Site URL** y en **Redirect URLs**.

## Probar en tu PC
```powershell
python -m http.server 8000
```
Luego abre http://localhost:8000
