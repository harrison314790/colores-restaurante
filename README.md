# Elige los colores

Encuesta para elegir la paleta de colores de la app de restaurantes. Cada
persona prueba las seis paletas en el celular, vota una vez y ve los
resultados en la misma página.

Paletas: Brasa, Aguacate, Pacífico, Mezcal, Maíz y Mora.

## 1. Base de datos de votos (Supabase, gratis)

1. Crea un proyecto en https://supabase.com.
2. **SQL Editor → New query**: pega `supabase.sql` completo y dale **Run**.
3. **Project Settings → API**: copia la *Project URL* y la llave *anon public*.
4. En `index.html` pégalas en `SUPABASE_URL` y `SUPABASE_ANON_KEY`.

La llave anon es pública a propósito: RLS solo le deja insertar un voto por
celular y leer el conteo. Nadie puede ver, cambiar ni borrar votos.

Ver los votos como dueño (SQL Editor): `select paleta, count(*) from votos group by paleta order by 2 desc;`
Empezar de cero: `truncate votos;`

## 2. Publicar en GitHub Pages

1. Sube la carpeta a un repositorio público (en VS Code: Control de código
   fuente → *Publish to GitHub*).
2. **Settings → Pages**: *Deploy from a branch*, rama `main`, carpeta `/ (root)`.
3. Queda en `https://<tu-usuario>.github.io/<repositorio>/`.

Se puede abrir una paleta directa agregando `#mezcal`, `#maiz`, etc. al enlace.

Nota: "un voto por celular" se controla con un identificador guardado en el
navegador. Alguien que borre los datos del navegador o use otro navegador
puede votar otra vez; para una encuesta informal es suficiente.
