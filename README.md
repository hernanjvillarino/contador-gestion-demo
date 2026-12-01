# contador-gestion-demo

Muestras navegables de la plataforma para estudios contables, publicadas con GitHub Pages:

**https://hernanjvillarino.github.io/contador-gestion-demo/**

- `index.html`: portada con enlaces a cada muestra.
- `muestra-*.html`: cada muestra es un único archivo, sin servidor ni recursos externos.

Todos los datos (estudio, clientes, personas, CUIT, montos) son ficticios. El repo es público: no subir datos reales.

## Publicar una versión nueva

Sólo queda la última versión: cada publicación pisa los archivos anteriores.

```sh
scripts/publicar.sh <carpeta-con-las-muestras> "Qué cambió"
```

El script reemplaza los `muestra-*.html`, revisa que los correos sean de dominios de ejemplo, hace el commit y lo sube a `main`. Pages se actualiza solo en uno o dos minutos.

Si se agrega una muestra con otro nombre, sumar su tarjeta en `index.html`.
