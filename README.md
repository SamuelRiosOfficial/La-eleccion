# La Elección

Mini experiencia interactiva para evento: una decisión entre dos caminos, un buzón de agradecimientos y un muro de notas adhesivas.

## Estado actual
- Pantalla de decisión a pantalla completa, diseñada para proyección 16:9.
- Camino izquierdo con respuesta de participación.
- Camino derecho con formulario de nombre y agradecimiento.
- Muro de notas adhesivas adaptable a pantallas grandes y móviles.
- Modo local de demostración mientras no haya configuración de Supabase.
- Integración preparada para Supabase Realtime para compartir los mensajes entre dispositivos.

## Configuración del muro compartido
1. Crea un proyecto Supabase independiente para este evento (no reutilices bases de datos de otros juegos).
2. En el SQL Editor ejecuta `supabase/schema.sql`.
3. En Project Settings → Data API, confirma que el esquema `public` esté expuesto.
4. Copia `config.js` como base y coloca la Project URL y la publishable key (o anon key heredada). No uses service_role ni claves secretas en el navegador.
5. Publica el sitio de nuevo.

Sin esas credenciales, los agradecimientos se guardan únicamente en el navegador actual; no se comparten con otros dispositivos.

## Publicación
El workflow de GitHub Pages está incluido en `.github/workflows/deploy.yml`. En GitHub, abre Settings → Pages y selecciona **GitHub Actions** como fuente. Cada push a `main` publicará el sitio.

## Prueba
Abre `index.html` en un servidor web local o mediante GitHub Pages. La importación de Supabase requiere conexión a Internet; el modo local conserva las notas en localStorage.


Última activación de publicación: GitHub Pages mediante GitHub Actions.

Fondo cinematográfico de la pantalla inicial: `assets/la-eleccion-fondo.webp`.
