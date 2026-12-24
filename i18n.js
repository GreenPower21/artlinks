// Traducción ES -> EN. El texto que escribe el cliente (nombre, bio, botones) no se traduce.
(function () {
  const EN = {
    // Portada y avisos
    "Un toque y": "One tap and", "el mundo te conoce": "the world knows you",
    "¿Tu teléfono no abrió el llavero? Escribe el código que viene en él:": "Didn't your phone open the keychain? Type the code printed on it:",
    "código de tu llavero": "your keychain code", "Abrir": "Open", "Cargando…": "Loading…", "Inicio": "Home", "← Inicio": "← Home",
    "Código inválido": "Invalid code", "Usa 3-40 caracteres: minúsculas, números, - o _.": "Use 3-40 characters: lowercase letters, numbers, - or _.",
    "Error al cargar.": "Could not load.", "Llavero no válido": "Invalid keychain", "Página no disponible": "Page unavailable",
    "Este llavero está desactivado. Si es tuyo, contacta a quien te lo entregó.": "This keychain is disabled. If it is yours, contact whoever gave it to you.",
    "Falta conectar Supabase": "Supabase is not connected", "Copiado": "Copied",
    // Página pública, PIN y redirección
    "✏️ Editar": "✏️ Edit", "Compartir": "Share", "Foto": "Photo", "Editar esta página": "Edit this page", "Escribe tu PIN": "Enter your PIN",
    "Cancelar": "Cancel", "Entrar": "Enter", "PIN incorrecto.": "Wrong PIN.", "Te estamos llevando a": "Taking you to", "Ir ahora": "Go now",
    "Es mi llavero · Editar": "It's my keychain · Edit",
    // Asistente
    "Atrás": "Back", "Continúa": "Continue", "Omite este paso": "Skip this step", "Crear mi página": "Create my page", "Guardar cambios": "Save changes",
    "Personalízame": "Make it yours", "¿En qué plataformas estás?": "Which platforms are you on?",
    "Elige las que uses. Puedes cambiarlas cuando quieras.": "Pick the ones you use. You can change them anytime.",
    "Agrega tus enlaces": "Add your links", "Tus redes, tu contacto y los botones que quieras.": "Your social networks, contact details and any buttons you like.",
    "Datos de tu perfil": "Your profile", "Esta información será visible en tu página.": "This information will be visible on your page.",
    "Dale color": "Add color", "Elige una paleta y mírala en vivo.": "Pick a palette and see it live.",
    "Tu PIN para editar": "Your editing PIN", "Sitio web": "Website", "Email": "Email",
    "Aún no elegiste plataformas (paso anterior). También puedes agregar botones abajo.": "You haven't picked any platforms yet (previous step). You can also add buttons below.",
    "Contacto": "Contact", "Opcional.": "Optional.", "Teléfono": "Phone", "Correo visible": "Public email", "Ubicación": "Location", "Enlace del mapa": "Map link",
    "Otros enlaces": "Other links", "Botones grandes: ponles título, un emoji o icono y tu enlace.": "Big buttons: add a title, an emoji or icon, and your link.",
    "Botones grandes: tu web, tu tienda, lo que quieras.": "Big buttons: your website, your shop, anything you like.",
    "+ Añadir botón": "+ Add button", "Nuevo enlace": "New link", "Título (ej: Mi CV)": "Title (e.g. My résumé)", "Descripción corta (opcional)": "Short description (optional)",
    "Icono": "Icon", "Mi emoji": "My emoji", "Enlace": "Link", "Documento / CV": "Document / Résumé", "Portafolio": "Portfolio", "Proyectos": "Projects",
    "Estudios": "Education", "Negocio": "Business", "Citas": "Appointments", "Fotos": "Photos", "Destacado": "Featured",
    "↪️ Redirección automática": "↪️ Automatic redirect",
    "Si pones un enlace, al escanear tu llavero se abrirá esa página en vez de la tuya. Déjalo vacío para mostrar tu página.": "If you add a link, scanning your keychain will open that page instead of yours. Leave it empty to show your page.",
    "Si activaste la redirección y quieres restablecer tu llavero, contacta al administrador.": "If you turned on the redirect and want to reset your keychain, contact the administrator.",
    "✉️ Escribir al administrador": "✉️ Email the administrator",
    "Tu número, ej: 521234567890": "Your number, e.g. 15551234567", "Tu usuario o enlace": "Your username or link", "Tu página o enlace": "Your page or link",
    "Tu canal o enlace": "Your channel or link", "Tu perfil o enlace": "Your profile or link", "https://tu-sitio.com": "https://your-site.com", "tu@correo.com": "you@email.com",
    "Vista previa en vivo": "Live preview", "Tu nombre": "Your name", "Foto de perfil": "Profile photo", "📷 Subir imagen": "📷 Upload image",
    "JPG, PNG, WebP o GIF · máximo 5 MB": "JPG, PNG, WebP or GIF · 5 MB max", "…o pega el enlace de una imagen": "…or paste an image link",
    "Nombre visible": "Display name", "Empresa, marca o cargo (etiqueta bajo tu nombre)": "Company, brand or role (tag under your name)",
    "Bio (puedes usar varias líneas)": "Bio (several lines allowed)", "Una o dos líneas sobre lo que haces": "A line or two about what you do",
    "Elige una paleta": "Pick a palette", "Colores personalizados": "Custom colors", "Fondo 1": "Background 1", "Fondo 2": "Background 2", "Acento": "Accent",
    "Nocturno": "Night", "Océano": "Ocean", "Oro": "Gold", "Rosa": "Pink", "Fucsia": "Fuchsia", "Púrpura": "Purple", "Esmeralda": "Emerald",
    "Atardecer": "Sunset", "Día": "Day", "Crema": "Cream", "Menta": "Mint", "Navidad": "Christmas",
    "🔒 Tu PIN": "🔒 Your PIN", "Guárdalo bien: lo necesitarás para editar tu página después.": "Keep it safe: you'll need it to edit your page later.",
    "PIN (4 a 12 dígitos)": "PIN (4 to 12 digits)", "PIN (6 a 12 dígitos)": "PIN (6 to 12 digits)", "Repite el PIN": "Repeat PIN",
    "Subiendo…": "Uploading…", "Error al subir.": "Upload failed.", "✅ Imagen lista (recuerda Guardar).": "✅ Image ready (remember to save).",
    "Imagen subida": "Image uploaded", "El archivo debe ser una imagen.": "The file must be an image.", "La imagen supera los 5 MB.": "The image is over 5 MB.",
    "Usa JPG, PNG, WebP o GIF.": "Use JPG, PNG, WebP or GIF.",
    "Escribe tu nombre visible para continuar.": "Enter your display name to continue.",
    "El PIN debe tener al menos 4 dígitos.": "The PIN needs at least 4 digits.", "El PIN debe tener de 6 a 12 dígitos.": "The PIN needs 6 to 12 digits.",
    "Los PIN no coinciden.": "The PINs don't match.", "¡Página creada! 🎉": "Page created! 🎉", "Cambios guardados ✅": "Changes saved ✅",
    "El enlace de redirección no es válido. Usa algo como https://tusitio.com": "The redirect link is not valid. Use something like https://yoursite.com",
    "PIN incorrecto. Recarga la página y vuelve a entrar.": "Wrong PIN. Reload the page and sign in again.",
    // Mensajes del servidor
    "Demasiados intentos. Espera unos minutos e inténtalo de nuevo.": "Too many attempts. Wait a few minutes and try again.",
    "Demasiados intentos. Espera e inténtalo más tarde.": "Too many attempts. Try again later.",
    "Este código no está disponible. Pide uno válido a quien te dio el llavero.": "This code is not available. Ask whoever gave you the keychain for a valid one.",
    "Esta página ya fue reclamada": "This page has already been claimed", "La página no existe": "The page does not exist",
    "El nombre es demasiado largo": "The name is too long", "La empresa es demasiado larga": "The company is too long", "La bio es demasiado larga": "The bio is too long",
    "Teléfono inválido": "Invalid phone", "Correo inválido": "Invalid email", "La ubicación es demasiado larga": "The location is too long",
    "El enlace del mapa es demasiado largo": "The map link is too long", "El enlace de la imagen es demasiado largo": "The image link is too long",
    "Demasiados enlaces": "Too many links", "Demasiadas redes": "Too many networks", "Los datos son demasiado grandes": "The data is too large",
    "El PIN debe tener entre 4 y 12 caracteres": "The PIN must be 4 to 12 characters", "No autorizado": "Not authorized",
    // Panel
    "Panel · Acceso": "Panel · Sign in", "Solo para el administrador.": "Administrator only.", "Correo": "Email", "Contraseña": "Password",
    "Crear acceso (primera vez)": "Create access (first time)", "Acceso casi listo": "Access almost ready", "Actualizar": "Refresh", "Cerrar sesión": "Sign out",
    "Tu cuenta y tu 2FA quedaron configurados. Falta activar tus permisos de administrador. Pulsa Actualizar cuando te confirmen.": "Your account and 2FA are set up. Your administrator permission is still missing. Tap Refresh once it is confirmed.",
    "Preparando seguridad…": "Setting up security…", "Activa tu 2FA": "Turn on 2FA", "Activar y entrar": "Activate and sign in",
    "Verificación 2FA": "2FA verification", "Escribe el código de tu app autenticadora.": "Enter the code from your authenticator app.",
    "Salir": "Exit", "Verificar": "Verify", "Código incorrecto.": "Wrong code.", "Código incorrecto, intenta otra vez.": "Wrong code, try again.",
    "Panel administrativo": "Admin panel", "Protegido con 2FA · se cierra solo a los 30 min · un solo lugar a la vez.": "2FA protected · closes after 30 min · one place at a time.",
    "Nuevo llavero": "New keychain", "Etiqueta (nº de cliente o nombre) — opcional": "Label (customer number or name) — optional",
    "🎲 Generar código y enlace": "🎲 Generate code and link", "Registrados": "Registered", "↻ Actualizar": "↻ Refresh", "Copiar enlace": "Copy link",
    "Cómo grabar el llavero": "How to write the keychain", "Aún no hay llaveros registrados.": "No keychains yet.", "Ver": "View", "Etiqueta": "Label",
    "Reset PIN": "Reset PIN", "Desactivar": "Disable", "Activar": "Enable", "Reiniciar": "Reset", "Eliminar": "Delete",
    "● activo": "● active", "● desactivado": "● disabled", "○ sin reclamar": "○ unclaimed", "Código:": "Code:", "Graba en el NFC:": "Write to the NFC tag:",
    "De 4 a 12 dígitos. Guárdalo: lo necesitarás para cambiar tu página.": "4 to 12 digits. Keep it: you'll need it to change your page.",
    "De 6 a 12 dígitos. Guárdalo: lo necesitarás para cambiar tu página.": "6 to 12 digits. Keep it: you'll need it to change your page.",
    "Ej: Cliente 001 / María López": "E.g. Customer 001 / Jane Smith", "Instala": "Install", "(gratis, Android o iPhone).": "(free, Android or iPhone).",
    "Escribir": "Write", "Añadir un registro": "Add a record", "→ pega el enlace →": "→ paste the link →", "Acerca el llavero al teléfono hasta que diga OK.": "Hold the keychain to the phone until it says OK.",
    "Enlace de Google Maps": "Google Maps link", "Activar enlace del mapa": "Turn on map link", "Desactivar enlace del mapa": "Turn off map link",
    "Desactivado: tu ubicación se muestra sin abrir otra página.": "Off: your location is shown without opening another page.",
    "Activado: al tocar tu ubicación se abre el mapa.": "On: tapping your location opens the map.",
    "¡Bienvenido!": "Welcome!", "Tu llavero ya está listo. Vamos a personalizarlo.": "Your keychain is ready. Let's make it yours.", "Empecemos": "Let's start",
    "Tu canción": "Your song", "Pega el enlace de Spotify o YouTube Music.": "Paste a Spotify or YouTube Music link.", "Enlace de tu canción": "Your song link",
    "Escuchar en Spotify": "Listen on Spotify", "Escuchar en YouTube Music": "Listen on YouTube Music", "Escuchar en YouTube": "Listen on YouTube",
    "Ese enlace no es de Spotify ni de YouTube.": "That link is not from Spotify or YouTube.",
    "Blanco y carbón": "Charcoal white",
    "Obsidiana y plata": "Obsidian silver",
    "Champagne y oro": "Champagne gold",
    "Lavanda": "Lavender",
    "Rosa palo": "Dusty rose",
    "Arena y terracota": "Sand terracotta",
    "Ciruela y rosa": "Plum rose",
    "Grafito y lima": "Graphite lime",
    "Monocromo oscuro": "Dark monochrome",
    "Obsidiana premium": "Premium obsidian",
    "Verde natural": "Natural green",
    "Azul tecnológico": "Tech blue",
    "Pastel nórdico": "Nordic pastel",
    "Mate tierra": "Earth matte",
    "Cyberpunk neón": "Neon cyberpunk",
    "Mate eucalipto": "Eucalyptus matte",
    "Lujo crema": "Quiet luxury",
    "Atardecer cálido": "Warm sunset",
    "Rosa moderno": "Modern pink",
    "Rojo clásico": "Classic red",
    "Elige tu color": "Pick your color", "Toca el que más te guste y míralo en vivo.": "Tap the one you like best and see it live.",
    "Blanco": "White",
    "Plata": "Silver",
    "Palo": "Blush",
    "Arena": "Sand",
    "Ciruela": "Plum",
    "Lima": "Lime",
    "Bosque": "Forest",
    "Nórdico": "Nordic",
    "Tierra": "Earth",
    "Neón": "Neon",
    "Eucalipto": "Eucalyptus",
    "Rojo": "Red",
    "Este es el primer paso. Por favor, selecciona un color.": "This is the first step. Please pick a color.",
    "Segundo paso. Por favor, elige tus redes.": "Second step. Please choose your social networks.",
    "Tercer paso. Por favor, agrega tus enlaces y tu contacto.": "Third step. Please add your links and contact details.",
    "Cuarto paso. Por favor, pon tu canción favorita.": "Fourth step. Please add your favorite song.",
    "Quinto paso. Por favor, escribe tu nombre y tu bio.": "Fifth step. Please write your name and bio.",
    "Último paso. Por favor, crea tu PIN de 4 a 12 dígitos y guárdalo bien.": "Last step. Please create a 4 to 12 digit PIN and keep it safe.",
    "Tu enlace es": "Your link is", "Escuchar en Apple Music": "Listen on Apple Music",
    "Pega el enlace de Spotify, Apple Music o YouTube Music.": "Paste a Spotify, Apple Music or YouTube Music link.",
    "Ese enlace no es de Spotify, Apple Music ni YouTube.": "That link is not from Spotify, Apple Music or YouTube.",
    "Restablecer de fábrica": "Factory reset", "Llavero restablecido": "Keychain reset",
    "¿Restablecer de fábrica?\n\nSe borrarán tus datos, enlaces, colores y fotos. No se puede deshacer. Tu PIN y el enlace del llavero siguen siendo los mismos.": "Factory reset?\n\nYour details, links, colors and photos will be erased. This cannot be undone. Your PIN and keychain link stay the same.",
    "Para empezar de cero usa «Restablecer de fábrica» en la primera pantalla; tu PIN se conserva.": "To start over use “Factory reset” on the first screen; your PIN stays the same.",
    "Datos borrados, pero la foto no se pudo eliminar": "Data erased, but the photo could not be deleted",
    "Ir al botón de continuar": "Go to the continue button",
    "Elige un emoji": "Pick an emoji", "Usar mi teclado": "Use my keyboard", "Cerrar": "Close", "Información": "Information",
    "¿Quieres un llavero como este o tienes dudas? Escríbenos.": "Want a keychain like this or have questions? Write to us.",
    "código:": "code:", "Etiqueta guardada": "Label saved", "PIN muy corto": "PIN too short", "Usa de 6 a 12 dígitos": "Use 6 to 12 digits",
    "PIN reseteado": "PIN reset", "Desactivado": "Disabled", "Activado": "Enabled", "Llavero eliminado": "Keychain deleted",
    "Llavero reiniciado · ya está libre": "Keychain reset · it is free again"
  };
  // Frases con partes variables
  const RE = [
    [/^Acerca tu llavero (.+) a tu teléfono y tu página se abre al instante\.$/, "Tap your $1 keychain on your phone and your page opens instantly."],
    [/^Este código no corresponde a un llavero (.+)\. Revisa que lo hayas escrito bien\.$/, "This code doesn't match a $1 keychain. Check that you typed it correctly."],
    [/^Arma tu página en (\d+) pasos\. Tu enlace es$/, "Build your page in $1 steps. Your link is"],
    [/^y no cambia\.$/, "and it never changes."],
    [/^Un diseño de (.+)$/, "A design by $1"],
    [/^Error: (.*)$/, (m, x) => "Error: " + (EN[x] || x)],
    [/^Etiqueta para (\S+) \(nº de cliente o nombre\):$/, "Label for $1 (customer number or name):"],
    [/^Nuevo PIN para (\S+) \(.*\):$/, "New PIN for $1 (digits):"],
    [/^¿Reiniciar el llavero (\S+)\?[\s\S]*$/, "Reset keychain $1?\n\nThe customer's data and PIN will be erased and it will be free to claim again. The code stays the same."],
    [/^¿ELIMINAR por completo el llavero (\S+)\?[\s\S]*$/, "DELETE keychain $1 completely?\n\nThis cannot be undone. To reuse it, choose Reset instead."]
  ];
  const USER = ".pub .company,.pub .bio,.pub .info,.pub .lbl,.pub h1";
  let lang = localStorage.getItem("lang") || ((navigator.language || "es").toLowerCase().startsWith("es") ? "es" : "en");

  function tr(s) {
    if (lang !== "en" || !s) return s;
    const k = s.trim(); if (!k) return s;
    let v = Object.prototype.hasOwnProperty.call(EN, k) ? EN[k] : null;
    if (v === null) for (const [re, to] of RE) if (re.test(k)) { v = k.replace(re, to); break; }
    return v === null ? s : s.replace(k, () => v);
  }
  function swap(obj, key, val, set) {
    // guarda el original en español para poder regresar
    const mem = obj.__i18n || (obj.__i18n = {});
    if (!mem[key] || mem[key].shown !== val) mem[key] = { es: val, shown: val };
    const out = tr(mem[key].es);
    mem[key].shown = out;
    if (out !== val) set(out);
  }
  function apply(root) {
    const walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
    for (let n = walker.nextNode(); n; n = walker.nextNode()) {
      const el = n.parentElement;
      if (!el || /^(SCRIPT|STYLE|TEXTAREA)$/.test(el.tagName)) continue;
      // contenido del cliente: solo se traduce el texto de ejemplo "Tu nombre"
      if (el.closest(USER) && n.nodeValue.trim() !== "Tu nombre" && n.__i18n === undefined) continue;
      swap(n, "text", n.nodeValue, v => { n.nodeValue = v; });
    }
    root.querySelectorAll("[placeholder],[title],[aria-label],img[alt]").forEach(el => {
      ["placeholder", "title", "aria-label", "alt"].forEach(a => {
        if (el.hasAttribute(a)) swap(el, a, el.getAttribute(a), v => el.setAttribute(a, v));
      });
    });
  }

  const nativeConfirm = window.confirm.bind(window), nativePrompt = window.prompt.bind(window);
  window.confirm = m => nativeConfirm(tr(m));
  window.prompt = (m, d) => nativePrompt(tr(m), d);
  window.tr = tr;

  const btn = document.createElement("button");
  btn.type = "button";
  btn.style.cssText = "position:absolute;top:12px;right:64px;z-index:41;height:42px;min-width:48px;border-radius:999px;border:1px solid var(--border);background:var(--card);color:var(--text);font-weight:700;cursor:pointer";
  const paint = () => {
    btn.textContent = lang === "en" ? "ES" : "EN";
    btn.setAttribute("lang", lang === "en" ? "es" : "en");
    btn.title = lang === "en" ? "Cambiar a español" : "Switch to English";
    document.documentElement.lang = lang;
  };
  btn.onclick = () => { lang = lang === "en" ? "es" : "en"; localStorage.setItem("lang", lang); paint(); apply(document.getElementById("app")); apply(document.body); };
  document.body.appendChild(btn); paint();

  const obs = new MutationObserver(() => { obs.disconnect(); apply(document.body); watch(); });
  const watch = () => obs.observe(document.body, { childList: true, subtree: true, characterData: true });
  apply(document.body); watch();
})();
