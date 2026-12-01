# Fichas de Obra V2 — PWA sincronizable

## Lo que hace
- Fichas de actividad: título, código, unidad, cantidad, precios, materiales, herramientas, pasos ordenados, control y notas.
- Fotografías, cámara, planos y otros adjuntos, galería ampliable.
- Catálogo único de materiales (código, unidad, precio, proveedor) y herramientas para reutilizar insumos en fichas.
- Plantillas de actividad, duplicación e historial de hasta 8 versiones manuales.
- Copiar listas o abrir WhatsApp, PDF por impresión, JPG por páginas, respaldo/importación JSON.
- Datos locales sin conexión y sincronización entre PC y celular con Supabase cuando se configura.

## Publicar e instalar gratis en GitHub Pages
1. En GitHub crea un **repositorio público nuevo** llamado `Fichas` (no uses el repositorio de Fontanar).
2. Sube **el contenido de esta carpeta**, no el ZIP ni la carpeta contenedora: `index.html`, `config.js`, `manifest.webmanifest`, `sw.js`, ambos iconos y (opcionalmente) este README.
3. En el repositorio abre Settings > Pages > Build and deployment > Deploy from a branch > `main` / `(root)` > Save.
4. Cuando GitHub Pages lo haya publicado, visita `https://handeress.github.io/Fichas/` desde Chrome en Android y desde el navegador de PC.
5. Android: menú ⋮ > Agregar a pantalla principal > Instalar (el texto depende de Chrome). PC: abre el enlace o usa la opción Instalar aplicación del navegador si aparece.

## Activar sincronización privada entre celular y PC
GitHub Pages solo aloja los archivos de la app. **NO guarda tus fichas.**
1. Abre https://supabase.com/dashboard y crea un proyecto nuevo (existe plan gratuito, sujeto a límites).
2. En Supabase > SQL Editor crea una consulta nueva, copia `supabase_setup.sql` y ejecútala. Crea la tabla con políticas RLS y el contenedor privado de imágenes.
3. En Supabase > Project Settings > API Keys (el nombre puede cambiar), copia **Project URL** y **publishable key** (`sb_publishable_...`) o la clave `anon` heredada. **NO COPIES `service_role` ni `sb_secret_`.**
4. Edita `config.js` en GitHub, rellenando `url` y `anonKey`; queda disponible en todos los equipos una vez Pages actualice. Otra opción es entrar a la pantalla "Sincronización" en cada equipo y pegar los dos valores ahí.
5. En Supabase > Authentication > Providers, verifica que Email esté habilitado. Configura la Site URL de Auth en Supabase con la dirección de tu GitHub Pages si los enlaces de confirmación te llevan a localhost. Registra el mismo correo y contraseña en la app. Si se requiere confirmación, abre el correo antes de iniciar sesión.
6. En el celular abre la PWA y entra a **Sincronización > Crear cuenta/Entrar**. En el PC abre el mismo enlace y pulsa **Entrar** con el mismo usuario. Usa **Sincronizar ahora**.
7. Cuando veas **Nube conectada**, los cambios ya pueden sincronizarse. Si no hay red, se guardan en local hasta que vuelva la conexión.

## Importante sobre datos
- **Sin configurar Supabase NO hay sincronización**, aunque abras la app con la misma URL en dos equipos.
- No puede probarse una conexión real hasta crear el proyecto y configurar sus claves públicas.
- La sincronización es por cuenta individual y usa RLS. Sin sesión, solo se conservan datos locales.
- La aplicación usa estrategia de **última sincronización**. No edites simultáneamente una misma ficha en dos equipos sin conexión.
- Los archivos no se incluyen en los documentos cloud como base64; se guardan en Storage privado. Permanecen en el dispositivo que los cargó y se descargan bajo demanda en el otro equipo.
- Eliminar una ficha retira la ficha de la base de datos; sus archivos anteriores pueden permanecer en el Storage privado hasta una limpieza futura.
- El catálogo copia el precio del momento a cada ficha; posteriores cambios del catálogo no reescriben APU ya creados.
- Haz respaldos JSON periódicos, especialmente antes de cambiar de navegador, borrar datos o actualizar la aplicación.
- El precio unitario y AIU simplificados **no son todavía un APU formal**. La referencia futura será el ID interno estable de ficha e insumo.